import boto3;

client = boto3.client('autoscaling', region_name='ap-south-1')
client.create_auto_scaling_group(
    AutoScalingGroupName='my-auto-scaling-group',
    LaunchConfigurationName='my-launch-configuration',
    MinSize=1,
    MaxSize=5,
    DesiredCapacity=2,
    AvailabilityZones=['ap-south-1a', 'ap-south-1b'],
    Tags=[
        {
            'Key': 'Name',
            'Value': 'my-auto-scaling-group',
            'PropagateAtLaunch': True
        },
    ]   
)
client.put_scaling_policy(
    AutoScalingGroupName='my-auto-scaling-group',
    PolicyName='my-scaling-policy',
    PolicyType='TargetTrackingScaling',
    TargetTrackingConfiguration={
        'PredefinedMetricSpecification': {
            'PredefinedMetricType': 'ASGAverageCPUUtilization'
        },
        'TargetValue': 80.0
    }
)