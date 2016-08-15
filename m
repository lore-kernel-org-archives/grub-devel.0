Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bZAOO-0004dK-FG
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2016 01:24:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55183)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZAOK-0004cr-R5
	for grub-devel@gnu.org; Mon, 15 Aug 2016 01:24:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZAOG-0001SZ-JY
	for grub-devel@gnu.org; Mon, 15 Aug 2016 01:24:51 -0400
Received: from mail-cys01nam02on0118.outbound.protection.outlook.com
	([104.47.37.118]:24288
	helo=NAM02-CY1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZAOG-0001SV-7F
	for grub-devel@gnu.org; Mon, 15 Aug 2016 01:24:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=Hk+bzdyszJwbkaFZkULLTsC1HFH4Txu0OcWIgMn9NlI=;
	b=f9aOPPou5tRpTcjILfZbvovWLebURQVv8v5PaMsbugzZwDWBXaml7DCYbMf8D+jIQdcivZ49T8bEekcU5Zljz4WTiAb0EqeLJL+6SgPykWNNnfzxLxrqAfIPmIUsaUFLqR6jki0NY/zGf2mqB/GNIeqFUYUmIYkP1TGxSTpSOqQ=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	DM5PR03MB2700.namprd03.prod.outlook.com (10.168.197.138) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.557.21; Mon, 15 Aug 2016 05:09:18 +0000
Subject: Re: Adding partition guid/uuid to the probe command for use with
	Linux kernel command line root=PARTUUID=$guid
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
	<57AF593D.4090608@gmail.com>
	<d638a911-0114-2155-dbf0-2b94ff1d581b@gmail.com>
	<2dcb99b3-2755-66f3-9140-962454d33bb7@ou.edu>
	<d129b1b3-599f-44d6-42de-00ef93974e4a@gmail.com>
	<8a631144-4854-98ff-8536-b73fdf3482db@ou.edu>
	<d9fcbf37-011a-058b-18ee-1acac4c176b8@ou.edu>
	<c36db5a1-d9f3-8d16-7664-1dec95461854@gmail.com>
CC: Nicholas Vinson <nvinson234@gmail.com>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <608321bf-8ba0-dde4-d903-e28ed0747911@ou.edu>
Date: Mon, 15 Aug 2016 05:09:13 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <c36db5a1-d9f3-8d16-7664-1dec95461854@gmail.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: CO2PR04CA052.namprd04.prod.outlook.com (10.141.240.180) To
	DM5PR03MB2700.namprd03.prod.outlook.com (10.168.197.138)
X-MS-Office365-Filtering-Correlation-Id: 2e049a39-e526-4408-696e-08d3c4ca4fc2
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	2:VYvFkzL/Q3lHVUXE2Cqkbiiqyr48VJtKy5rqCXU6DdVJuuDzDOEnuJDyXVj1kae9HXGCN+SHcAMow2eE/SaoRnJS3poGVOMo6wVbQQv1uwQpwXKIX6md7c+vYLpKUZkNxgu/k6dHsKwKMO5mw93co0+Cl19XLdqVX37Y5Lzhcj/KPw/YQiGTOvzQrN65oIHV;
	3:xP0DlnxmDs3DwukYpeGYaR0hNDPFbXERoJGw8+iXALgzISTXcZiyQBfK66wIyG6Ymf22TYqzFyP6JB9/Ah2Wwp9/j/jAG0U1YFI9WTFdG34v0QMpYyjMRfvcnF6+Nrc+
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DM5PR03MB2700;
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	25:WycINZs/uU0VIJ0JZzdYkziWEnMpS6z0sK2H8j8EX+x72FlxldteQ9kNEsQDW0jV8Uy6CdepZpvoJlphyEYivqeZ19NB6++TsMn9HLswy8LfuDd3x7op+obR2GAnvOxeClhIHItsDhchtG/SRWKQOwSi6TXVso+/6RjU1r5By8621hve9aZ2ZZBCFQFg5oXX5JGW1ybO2WIy42+d/x0pcu5B6iak2ckLV0IOJOhzxjMGCGB2QeZSQiC2gGOpoEjr/oCBgdNnOTeRJDTo/zXMURadye55lgQzJB36xl4uqTE8cA9SLSeKXtQKRm2t6s6hgeU3Xk9szyzZkRazNCBnyz0VTAaIrkcpvXtBDdy7zi+Kt0ZRT3RoUpKJn2So2TYYSQ2d/NnNt2XhZOUNgOaJmmeAK34eZKNLFSUbSMIJjQR+hH4IhyUBHwSe20dh26RRiA5jBcYC259A2MoV6DMJCpAsZuGquwc29saqv9sj0SaTWRvdXGlt0Xl22m06oPhMIMj5g+IXMKWOlV55I42ZP0LkXjs1ZipvOaFwzfY0yhX4OdN5AtpOWJlwlJV/5UAbx723zoC5EMU7HLFbw2IjZ7t6WiCLpBOdDKx1yrTH7LI1jfJyI+eMjq/u3Tv130a7kONxFt1zmqQPg9Fy0F4IhrcMXAs74dEMH2yF7FQAbVzOu46J2q+OG1wdI7JmNTYK;
	31:LA32CkErUMBfWQBzqQ9LCaXsIcV3RwF4rJOIq+zzhZ5ocWF1r6i+9Rf44bjmGLJ/qxyB98FmOaSKHKkr1zClQq+brX86K914+Pgp556vPrUtOnJV07hNKRgbrX6fYboja3qwLWsqLpj7ZnLOCh3fMtH7sOaEWJKgcY5BeG0yn43wn2dpO9hzFTqIoOeB2c1NJGK1z4rYTAlGGfmfF3OvNc+pIJINQpJFu/TZQ2j3vNo=
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	20:439OANoW9iDqa5zzySUUWlCinAS1tcrGi8ObCSCGwxEvyXxu+RignA3M5+fi4eeup+mv9fKxguKYMzBsJw9yDbP/pbJlixUVlTjsGa443eCFZFV0Ju5XXQ8jzizRxqXNKay0ElvPLtjTrWsC4yRdNuWQqzjir2q6eVRe0M5xDSQQC/vlpO/fr3/8+A3VAXnZ1ZfZtccz9xeUkK7L7ZfHqRTWZRk/1dKXBSL6Bn7IPnZvfge0VMnyhRT3rHwaqMqXtfG2kFASmjZGkB521+AWoc6yZBlsW+WjFtMveF7OWlQeD/UpdNPcc0qF09k8vuJFxmHJhEFULRNCISpxGnNSiJJso+0ZKYLHFFFIa/wzUV7mdil51uMFLlqPVFindjeXF2hAu0GROyD2B8hdavs1ND9p39nmyYcBDMsaaJ6MEI4XqxWvXsu3zC1z9YHYI+nbZhDsRMR0s0b7HWvdrq3o6Sl+ywu/WgZsZrtAJDG+ewUTFar7thci6n9whLYuOKJA;
	4:CL0Dj55G0aAyO+E9ssJ8NYoX14NMAQbv0JAHu8Jmo9Rurqm3XAu+kyH+hjHvBu8AZSVUGpT/K4KqY6e6mEnO9a0WdPUkOGWt8EqfabWV9xZ59clkOl4daqz9jQTco4mVjqagdULi5iVd6tauOE7eRZUEVEdxaQvAMRSEp8sqPI7spSTd0X7o97tc82tVmF3OU/H3m/Iqtl7IrtXONaRly5T+ExVnkzSFpaeN1mXJDPUMqXCkGL14ENY+4Bz/O7S6dcwuIzIUOJA6ZKF8iWWzAbLPaF2L8Zn0VHh4vC83VAKyHaiwsjL8dWvV1XOeoswM9Nk1tulM/J/BquddyTaKavfztJ6iFYvT0bTwwvCgzglSkwicDR8ysn/IjpCRAd7bYJT9a7n5fPaT4VAm4wEUdQ==
X-Microsoft-Antispam-PRVS: <DM5PR03MB2700F133982AA57415769AB2DC120@DM5PR03MB2700.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:DM5PR03MB2700; BCL:0; PCL:0; RULEID:; SRVR:DM5PR03MB2700; 
X-Forefront-PRVS: 0035B15214
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6009001)(6049001)(7916002)(377454003)(43784003)(199003)(24454002)(189002)(51694002)(105586002)(54356999)(76176999)(50986999)(31696002)(75432002)(68736007)(2906002)(93886004)(101416001)(2950100001)(4326007)(64126003)(50466002)(77096005)(86362001)(31686004)(42186005)(81156014)(81166006)(8676002)(23676002)(2870700001)(88552002)(19580395003)(36756003)(33646002)(189998001)(92566002)(7736002)(97736004)(4001350100001)(305945005)(89122001)(5001770100001)(106356001)(7846002)(66066001)(83506001)(6116002)(3846002)(586003)(90282001)(117156001)(47776003)(65956001)(65806001)(65826006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM5PR03MB2700; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtETTVQUjAzTUIyNzAwOzIzOm50U01Qa3F6RTU5VnJkM3g5U3NoNXlhbGxn?=
	=?utf-8?B?L0d1R1AybHBIMHRwNnZKK3JrQ3BZbVNhYlllNDJsTURTaXY5eElVRXQ0Z3RO?=
	=?utf-8?B?MlVNYTJaZWlxYklqakxCQ1g3Q3ArUTBHYVdQTzQ3QldQWnN4VUxyNkNQTWxG?=
	=?utf-8?B?bW52V29jWUtLNEh5YWk5WHFjSXE0NzZUcjU2anZCSlhvdW50TGpIbm9OT2Rr?=
	=?utf-8?B?TS9ON0RLVnpQUFo4bzNqUUJpU1d2eUNjWWtTYU9qNzI5NGFSTUgybGNkSWwr?=
	=?utf-8?B?bUVMaXBxYnd6bHBpYXlXcnFaOWhQbmpUN0FPKzVacUYrNGJlT1dXU1VGeGtm?=
	=?utf-8?B?ZHpDc3JId2FLQ3doWU9iTWd1VjdSSFNHQXlSbUYydnp6d0lHandNMGJ5bW5F?=
	=?utf-8?B?bEVBdWNEdU5TbFpqYzQ1KzRadHZFZU5xbXFvZUt3cHJvUmM0Tm9iaHBvV2VS?=
	=?utf-8?B?bW5vMHBuekFTcUlCTGdPNXRDSEViRHBmWklDZGpVUWdSTjFhWEszOGtjUUtn?=
	=?utf-8?B?Y1IxQk1xU2Fxb2tOU3I2VVFZdVFYYTdDb2tDYWtidDFoVDdOWU5Qd0ZNZXg5?=
	=?utf-8?B?VjZSVGpnRkk0RGZYaUJ1dU9aaGM2dVp0M3RoRHB5cjlZdEFHaEF6UjVmWmhS?=
	=?utf-8?B?VnQ1YlRRelI5U1l5T3VZSzBRdWpHK3dyQk1XVm5Vb3E0cWlFd3Rhbzdvajd4?=
	=?utf-8?B?aEM1eGp6K09TaGlTdEJnK2FGaStHYUYwaitxRHMxYWV0SWFVOGNGM0ZIUk9N?=
	=?utf-8?B?VWJpZHRnYllsRjkyOTN2RzJlRFNxRGhrdGIySGRteWEwUktEemhETzRQeXFH?=
	=?utf-8?B?RGRQdmZ6V2RIRXgxS1FOU1g2QWNoemNQOTFETlg1Zzd6dTFwWUNpWEVQUnNt?=
	=?utf-8?B?N3o1d0hNbVR5TVhkSDd6N2dlL0xMamlLTGF5eHg4azNkUnQ2dnhQMk9pQTlq?=
	=?utf-8?B?Nm82blhRVStNbzgyUk8zK2ZFRUVWQzE3d3hKTVZNK1hTbUQ3RUxrYjM3cXVo?=
	=?utf-8?B?T1FOOHpZZ1RvRTJtMWdIMkl6YUc5ejMzVHVBWndndisxQ3o2V1l5aFNXZ1lE?=
	=?utf-8?B?cXNybzBqNDBGSGg5Qjc0dXI5YTZUSzhNelZpZzZqcm9DZ0taNVU2WTYzQWRq?=
	=?utf-8?B?UnAvZHhHOUVqS3g3NnF0L1lOUDlEUEJ0THVyMUc1NmlDQ3NqRUtxNDdUODdW?=
	=?utf-8?B?SkVHTzNuQ2wra0ovaUxDRnYyUlR6d05wU1g4THlFY2F1b1JtRGRxUmpJT0J5?=
	=?utf-8?B?R1E4VTZTZ2VxTGpYWEd5TlhCZ3VQSlErZk5TMTBVc0N4cG1BdmhKVG0wQk10?=
	=?utf-8?B?NUdhSnpZK2R6M1RrRkdsMWMrakVOU3M0VWVQaVFTbzg0SlFwcnNlSjZ5amky?=
	=?utf-8?B?NVAydVhscnFHTEt1RTlRSGIwVVpGUkxtODhWc1hHendKMXFtT2FXWmJXcUhh?=
	=?utf-8?B?Z2VRZ3lkZEhhSFE4eHU2QUwxWXJJOXBZTG9yZkk5cUZtSE1qT2lZdHh3MjZy?=
	=?utf-8?B?OUlJNkNrUklEUjA3cWtrVDVPWkZSTEhFOTE3SzZVRVV2V1MrV1BTNTI5SGJp?=
	=?utf-8?B?ZlFhbmRKaFJwRUN2SHF1S25lSHA1S1BaMllKRnFCK29DTWdhK0hjanUwYUpS?=
	=?utf-8?B?V1dmcHBoOS93U2FuZm56eDJMNmdoY1dWQWQ2bHZUNGNKSGNKdTU0SjdLanNt?=
	=?utf-8?B?NW5hdTFTLzN4a2lWNTFwbEZaRHJDblJmMVpPVVk3WjZubGYwZHAyVmhjMG1F?=
	=?utf-8?B?M0VhOVdWVjlsZHNUNE9mRGkwTCt6UnlDNUJ4VDVPVG1pa2lYYU9sNnc1c3kz?=
	=?utf-8?B?enNGRVJ4bzQxZ29TNmhiZFRPeDdHYmllTkNJZFdOc1U3NWZ5WncxUzlNQzNG?=
	=?utf-8?Q?DN00GLp+TBk=3D?=
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	6:nrZEuNQG3vvRi490IUEyCh3vM/A8Oy+x4PF5XZhcj6W0wahhB3J1tzHrvgSXS6Zf5pQZELwi1qzSYHyfQIOOj8zzgzqFkMeC1nyO0Xm/OIfNqpslZAxPmDkw+eNzscoIpu+EYN3CXZb2PS/mBsan9FFWKQBTBPW7L2CValrpNYW7zhTCpV6tTn1jkE8Lbu1MIk/06rQHGYxRALLLiYjMV6E7GA0d3hJo+zV5h3UNxu951M/aAlSqhMZ9nqwaUZvCX07ow0EtdggBdFqMRBOTSbO3N4c06yLCegf9Pp73ArE=;
	5:yHiTrlNEiRYLKgP2OrASZ18vPJUWrur00pzCrVtO9C8D40B0lpZrFIYSXPqNfe2mSpoUKemnd2nB6osqWp+4PIjXbDwidGX9bXDpn19egVn/klH7oNJRKA2WWLejxFN7CTM6qcjHbVFFM9iKioJ2Vg==;
	24:KET40YeZoR6ViwPWKikdOfwdJSQ03+Mwr9ErK7reTXzx/RajaJmHscVzKvfV525sWMNeswnFXulT30FdnXuuACAFNlglaBTWAgJZHp8V5W0=;
	7:t/OR+m1JtRCWnT32tdfke8NDGX/C6xHZ70I9V/Euo8Kz6FTL0DCyAQi6hVSqgccjV6pEfdHc1GsJHnwTkA50KYb40eDhtZjfUHBmQg2IOLaJhj4Xbuw7+A8sbTV1dd9IezviKXS/PUpkkg1i55W8hjGiqW5fDVqC3ywGsqGhaZf5Q2MaZ4J1e9GrTyDoxydlMb1Dem3FHqQnroiRJzjTJqyGzAwdIHtPpwZk6dMEcL6NxZG9MVjKnTdGrdxrdfIR
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Aug 2016 05:09:18.3345 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR03MB2700
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.37.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 15 Aug 2016 05:24:54 -0000

I have not started testing yet, I'll do that after I have the NTFS Disk=20
Identifier suff added. I just wanted to make sure I was headed in the=20
right direction. I see I still need to make some adjustments and I'm=20
talking to Nick now about how our proposals overlap.

Thanks again,

Steve Kenton



On 08/15/2016 04:04 AM, Andrei Borzenkov wrote:
> 14.08.2016 21:31, Steve Kenton =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> I have not look at NTFS yet, but is this more what you were wanting? I'm
> Yes. Did you test it?
>
>> not sure about the printing, should grub_gpt_partentry.guid[16] change
>> to a UUID struct?
>>
> It may make sense if we started to actually use it. Actually we may
> probably just as well get rid of special case grub_gpt_part_type_t.
>
>> Steve Kenton
>>
>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>> index cf2793e..8ff4ff9 100644
>> --- a/grub-core/commands/probe.c
>> +++ b/grub-core/commands/probe.c
>> @@ -24,6 +24,7 @@
>>   #include <grub/device.h>
>>   #include <grub/disk.h>
>>   #include <grub/partition.h>
>> +#include <grub/gpt_partition.h>
>>   #include <grub/net.h>
>>   #include <grub/fs.h>
>>   #include <grub/file.h>
>> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =3D
>>       {"fs",        'f', 0, N_("Determine filesystem type."), 0, 0},
>>       {"fs-uuid",        'u', 0, N_("Determine filesystem UUID."), 0, 0}=
,
>>       {"label",        'l', 0, N_("Determine filesystem label."), 0, 0},
>> +    {"partguid",    'g', 0, N_("Determine partition guid."), 0, 0},
> Linux is using PARTUUID and patches from Nicholas use --target=3Dpartuuid=
,
> so let's stick to it.
>
>>       {0, 0, 0, 0, 0, 0}
>>     };
>>
>> @@ -154,6 +156,43 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
>> argc, char **args)
>>         grub_device_close (dev);
>>         return GRUB_ERR_NONE;
>>       }
>> +  if (state[6].set)
>> +    {
>> +      char *val;
>> +      struct grub_gpt_partentry entry;
>> +      if (dev->disk && dev->disk->partition)
>> +    {
>> +      if (grub_strcmp (dev->disk->partition->partmap->name, "gpt"))
>> +        return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> +               N_("partition map %s does not support partition GUIDs"),
>> dev->disk->partition->partmap->name);
>> +      if (grub_disk_read (dev->disk, dev->disk->partition->offset,
>> dev->disk->partition->index, sizeof(entry), &entry))
> You need to read from partition parent, not from partition itself. Usual
> hack is to reset disk->partition =3D disk->partition->parent. See e.g. in
> gpt.c itself or in mentioned grub-probe patches.
>
> May be we need to provide something like grub_read_partition_container()
> to encapsulate it.
>
>> +        return grub_errno;
>> +#if 0
>> +      val =3D grub_xasprintf
>> ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x", /* should
>> grub_gpt_partentry.guid[16] change to a UUID struct? */
>> +      grub_be_to_cpu32 (*(grub_uint32_t *) &entry.guid[0]),
>> +      grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[4]),
>> +      grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[6]),
>> +      entry.guid[8], entry.guid[9],
>> +      entry.guid[10], entry.guid[11], entry.guid[12], entry.guid[13],
>> entry.guid[14], entry.guid[15]);
>> +#else
>> +      val =3D grub_xasprintf
>> ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
>> /* guid is big-endian */
> No, EFI GUIDs are little-endian as was discussed in another subthread.
> See also grub-probe patches.
>
>> +      entry.guid[0], entry.guid[1], entry.guid[2], entry.guid[3],
>> +      entry.guid[4], entry.guid[5],
>> +      entry.guid[6], entry.guid[7],
>> +      entry.guid[8], entry.guid[9],
>> +      entry.guid[10], entry.guid[11], entry.guid[12], entry.guid[13],
>> entry.guid[14], entry.guid[15]);
>> +#endif
>> +    }
>> +    else
>> +      val =3D grub_strdup(""); /* set guid to the empty string */
>> +      if (state[0].set)
>> +    grub_env_set (state[0].arg, val);
>> +      else
>> +    grub_printf ("%s", val);
>> +      grub_free (val);
>> +      grub_device_close (dev);
>> +      return GRUB_ERR_NONE;
>> +    }
>>     grub_device_close (dev);
>>     return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>>   }


