Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYfVG-0005cR-MX
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2016 16:25:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfVE-0005cL-8i
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:25:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfV8-0008Uw-6Z
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:25:55 -0400
Received: from mail-bn3nam01on0103.outbound.protection.outlook.com
	([104.47.33.103]:32428
	helo=NAM01-BN3-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfV7-0008Up-Vo
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:25:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=XOi8OBq0GHytIXRos2dphmO5WcWQJcTUiIBszFoqU70=;
	b=AalB3s0fmqi1RSIrhUTfRIbuX1IVP8eqnmq3mLepgzwjZg6RacLCP/B6OeViTzG/xASVqlHgOSVplCVIXgrWHs8WYAYuksAc9ZOq8a5Nf6ql6lVNTY7iUbArpZd8orQpxfyjBoDk61VT6e4LYqLsArB0Ix9E1A7q0UkOk2HWSIY=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	BN6PR03MB2689.namprd03.prod.outlook.com (10.173.144.8) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.549.15; Sat, 13 Aug 2016 20:25:46 +0000
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1) at
	boot time
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
	<57AF593D.4090608@gmail.com>
	<d638a911-0114-2155-dbf0-2b94ff1d581b@gmail.com>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <2dcb99b3-2755-66f3-9140-962454d33bb7@ou.edu>
Date: Sat, 13 Aug 2016 20:25:42 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <d638a911-0114-2155-dbf0-2b94ff1d581b@gmail.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: SN2PR10CA0036.namprd10.prod.outlook.com (10.160.12.174) To
	BN6PR03MB2689.namprd03.prod.outlook.com (10.173.144.8)
X-MS-Office365-Filtering-Correlation-Id: 1836735d-d597-46f2-63aa-08d3c3b80271
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2689;
	2:VAEa5Zdge5lwkE0dTSfI6L9yFGIHHf5abPE8Wj+uzN7VwFEasCTAV4Sk9wvHU441XB3VfmxAsAmowJzapCI3mJNKbgHYLJF1afD1+lOywZ/6o4sEgwNFR/tHJdCrz2DfK8f+ICg60arUfgOOih6oJpNj8CZJXFOdTrOwo2mcwgS36fp9q9bxkXcmOQAGW2jU;
	3:ocOJVa772SyA7qS7gon8dxHd+3GDZOafraaiVtnkR/VQwsLciMKnrC5OST1sBq4JMGxNShEFog+uxKULZRCdDV72kuI+mZq6BFXFc0EhS1a8CEmAH83SulZHWB5M8jld
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:BN6PR03MB2689;
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2689;
	25:vgV7M8m2kCCnFEhMnGW7P9SxxHA5D7irbo2+0akaQlwKVB0gs5q+F3Pk0IYeGxM/BvhWEq5BLucSsFbgQ4/whyJc1unKWfo1kcEZQ2PmnMPMXndqTdXTYaOH5nEH4iGRD4XpJsHfnFHwWXjDbWylI0LE/0lwctoSDWB3RVNR/GEH3UQlHlEpDsorAXa8K4WvSs47W6s4bNM3/QXLD0R+MKMpElPKUbmGBAqWUPNlorgePcQqcCyH9b1k7OnfmesgzH6eMQXb9s7tvCEL5hFyEgc47dECkspn1nCMnqszxlWjtQdp6/BterS+QRIuKfnj4bG7HLdxz4QZ1rgqnj7+Q1Lp/sd+xpnoHGZD6ApHzUATinvLygDBN2zbOkSJSAnGGiFLtwhGLlSVor9J4iuyy2ZAFSIogUFPRS5vKOgSxhT7k9oB3QtYEUU2BOo55ggo0OjcjcA1K8ru9taAVRhXgmE4v4kY2eUgGQgU+IocNQaBPVLfTt2um3asGQcviUfoUkwvJidwLUfN1F7zkjhrAGJnKihF9Q/2KTtC9MR89LsK3Xn7BRXOTKXyDM6DCGJVFx36PHb+l/3ZN5GRov0AtuvqeRv7Hz1+LIfQC/qJj7mhdGxkseUunoNlhxEK9yQFzmHQO+ebe7bKRwJstpfJkKIV6l4Lxzl3O56/M3fUyUNQCP+B/E1zu2//7S3Lvw6j;
	31:BQB4SdciwVlHlAnjppXOOvm6dRRkmM/zKXmc0Kopplkgps8bael7/VwuEg1QsSX1wz/ZVr6kfOe/DSISNF3Q8ffqIATM3kQm3nSpQCEsHt4/yY/ACAg6JIsTiLVjI50P4JOj01Wy99VuW5ozodc8B1mHX6CD3JGi8Xz8tXX3S1+Yiw5CdVQgViF8OtdH/C48+vbLj6bSnWg7tp6h71vPF4Xo/8cDyGVdskMJ6QZUaCY=
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2689;
	20:SZ7GV10iWRgtrlG6y1rK8RVD5vmSHjJOE5mvk9bZVCyAaC4/srrOph+tOhFLhuPD7xZpTS7kj0sikEZRoGrvu9E5S5l/9Guh7GbE62Dmdj+QXZS/3+mj8+AakOEOw0NbvLNuX+WBj9fAImgcYfMW7tZfOCGTur0uPqntpIcQeKBENMhQ5BaFFedT984vtiPJBc08OfzGHoJROI+niuwxxpHOSJPUjtSKm81Q8a3WXZxX9aAVeDCEzeFwwAEBVT18o9UaHbQbd4Caf4X2wH9t0t2HKDtvGGo38tMhM0AHV37X/orlXl/PCPFGYYPiIaysc/eN0beNIkNRu9SgWG6zX0CqlnRoykN+gsPVAbdtHvY5qlqecty6lifLG2M2cLQ5LyXBuQqyu7DExU8PLh6U13R5QUYHb9ntua0niWWNCIeF/cBh2MjNIOFtsan2xRsVPytgu17nCgMW/5POLJ/DxCGnhJOQlCUVgo26BqtsiawV3JMdstBrcATjZev1J+DG;
	4:gLywNYP0kTeCFGcDsplbcX3aSyyBhLUvp1X3mkN2c/Q+3N/07629usK9OKeawrzwsV8ghOaEBuyee4QHVgxo0IeyKz+TKgcfWVr/nZwNoWUwSweKTyOlMjqk/euke3HpB5ef1QKtIUPQqybloFTfjdg9b5/924N4WgX/1Vo0+4Eq94bUJSOwSt8S/FeIhbBMiTV0HuELjTenXzXo5RjctiajUkEB/X4SGYgRXbS5IJUD5aALg+W4WCLYRES7mdbe/bCCAz6ps5vxVumbUVWJU4HbBw8fao62+hI8QrfPDCw5a/HM9pSdcVM4lIIutEP4WmkMma59e9u863ItHXwKFts29k+3Lv0NGv14JhoDrWe1p+Sk7o2pSJLI0+zTpwfxxTl54BtZUoTdEj5/QLBMeA==
X-Microsoft-Antispam-PRVS: <BN6PR03MB2689811B5F6F2FF98D478EB0DC100@BN6PR03MB2689.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:BN6PR03MB2689; BCL:0; PCL:0; RULEID:; SRVR:BN6PR03MB2689; 
X-Forefront-PRVS: 0033AAD26D
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(24454002)(189002)(199003)(377454003)(31686004)(42186005)(6116002)(3846002)(586003)(75432002)(33646002)(64126003)(117156001)(50986999)(90282001)(76176999)(101416001)(47776003)(65806001)(65956001)(77096005)(66066001)(54356999)(2950100001)(97736004)(2870700001)(88552002)(4001350100001)(81166006)(36756003)(81156014)(105586002)(7736002)(305945005)(31696002)(83506001)(8676002)(7846002)(86362001)(107886002)(575784001)(5001770100001)(50466002)(189998001)(19580395003)(92566002)(89122001)(2906002)(106356001)(68736007)(23676002)(65826006)(21314002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BN6PR03MB2689; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; BN6PR03MB2689;
	23:pHUVMk+E83qJAbVaSR5FgQDBYE9ggauIQbDcF9bis?=
	=?us-ascii?Q?8WoDlHlIxrlt7pa3gydbZ8Ger/q7RPRpAAKCKMjeMWcnd/+3RTmxLVG7scD2?=
	=?us-ascii?Q?Zu6SzPg/54LAGQK79jEvaD3j4FFEx7TZRsnGactNs624BjL3I4Vz9NngCY4P?=
	=?us-ascii?Q?cARdESaQiDXMWhTO3Rg3WH0y/0Vur7tijhcrbZpcPa+g8Bmk1sDqOD7JMZAv?=
	=?us-ascii?Q?kA6Y3ET64C3Unz5Jt8bv3nioDkkCyMZ9OLmGpdjT+rAcJyQu9gzzOky6S5cJ?=
	=?us-ascii?Q?tK0w4lTYEyERUjxVK6cKHqd156KBNQscBCM8vKSnEVXJwB4BBQBmzsoaLleZ?=
	=?us-ascii?Q?hEoe6it8G3KO6z+ASKjCTBwD1PeGa4AhQ9nIR5eFfNRyF2jlncu9n6ycPOYk?=
	=?us-ascii?Q?hLQZ999RV/eEjQ3qCU2mZQioLHi2lsfI+X1slcRWcpIIEyEiPFdgmXepRTST?=
	=?us-ascii?Q?4+utlD1fvmIKH7zuJU/JdbTbxYe0zn9j/UYHg6rVmhp1kP1T+fAl1VSDDYdE?=
	=?us-ascii?Q?3VFlcrS9UYUeupq4SOMjufD91CnevZIJBcSi9FctN2EEsqLAh9SK2YLMTdGa?=
	=?us-ascii?Q?kgaE4Xgv+kJ9rMAWC6fLXT451Q1PO7u9MKRRJcwjGQLCyrln28tiDQdr+IEL?=
	=?us-ascii?Q?uxk+eS5OhlTwq4jl2ZiI4xdUg4q7p8Te7PeDsdkC1/B3CtC0FOFGwWxz9A+T?=
	=?us-ascii?Q?abPVT/LznNtB682m6s7XhgHeDflKSm+QoExh+vR9bdIky7Wrkr0QzVCF4Kqr?=
	=?us-ascii?Q?D5pDgmi+7BrqglP1bDr3Z9jDO6JaJcGepIw/4mg5t5+RUIgxgfC4SP0/PPbY?=
	=?us-ascii?Q?eK66hA7Ky7yX8lPhChC4LDMfxP2gbckgvx/7VrD5dEX3ZIJI6HqWu28uizvI?=
	=?us-ascii?Q?XBxcHUOlLHTP7nshHGxIBFGlDR6kTKeIDWhbyoy5Ip+BSrxLwgXpMK2HknBq?=
	=?us-ascii?Q?350B9eI6AvZZZxThluZ5zAZi4qrMJA5pFoA82yvrKC8PiUQbXU962Btb3zFv?=
	=?us-ascii?Q?m6cSBkLBCRFyhZgCarxNV9iIVtp03Bl0APeeV9UwB3WPWmvx5nP8CplPG9Ad?=
	=?us-ascii?Q?zY2dGbKtDmD06GKxdGimEDKlhshOwcKUXlopnsr1ObdXbfMxe8BQouXaqKWH?=
	=?us-ascii?Q?gU3pxVQ+e5cgf2yTBBdGHPkZ2WCaXlSr/PN7jLQAbmCUU8IzvKpKmk2UjMZv?=
	=?us-ascii?Q?NfnYLws0nE1VBttqfVSDa1XkWhldnUTU2CN5KAHlZOiq1sMFg8kBnTsbsLR4?=
	=?us-ascii?Q?vqqg7IuIM14LEXt2/BLfHYY+pu3Jb3r5J5LQ45e8A9wfgSzjwo3W17JK9wSB?=
	=?us-ascii?Q?wjw1Lu44S6ue/3KgI6XW4i9Bzsnc/ZlbL6/wmqq6hUemqPndxgdcciGipDa9?=
	=?us-ascii?Q?HyB1DK/5hGhDMTTG6nWGFJbUbk=3D?=
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2689;
	6:iLM4neL4jsiYNWJzjl5niN9+5K3BN0zHVZtWHyL22kMr2D50TSpZ8U+7Y1RJIZBEYTM2N8O2bKXUxnUWJYC3jlYYVMrbvHhCMWFF+gNBzGBJnp5yrxqHtMOjS9SZu8hIlVLlX6Oq4ONypzoQBNhbHuFPs44hY0YyTSd/oCak1FP57ziVdQZtRJK71iTwg2uLEGxj1BlYntHsuKTXVNTQrFQ5f3FM27B8ZMeLJRWo1wLC5SoRnAjqXvHGLG08MWU9BvUByZJ6mcB7DhmM6WIzle0CiwOE89fviGF0SHNjJh0=;
	5:/eynpj4/huatqRjaPjhHONCTvFKAgDUTdtMGIc024o6GgsRanDZM51xpEZ7TUuPPuYp/zSQkNrzSeR6s0SKnKfh7rG+sqP+ii+q9uwU5n5/A8QAmybYEtx15IRkPFgH2YyPdhYTne6LmM53ReUKIhQ==;
	24:tqK6UIT88kAVq/v3b8lPl/47xcFl+UiHgwopLuehS0oNcSN4WB1D+ShU0h8//CrhDT7p1S11abimiEWhNqArvNcxpouFLDHdJ/T8Hr13ymk=;
	7:8OiRh6+tFIE2JbbG3KtaxGCMxj8ckcFYMCGYNGzpJaIFeAl94dsXZdv+HE+99FLcv0ZeMv0XZxXoq8rsvt7LUbXY7KjAwzI/lCeEYbLbPReZ1fvkXqSxHnRcQD4eyDP0ujlYgEgdvmTNzTooffmYHK8oz7U2heW1hbSnPhRsLHVi2Pm68jxT8441m+A46KDH4Ll+cr332ZR44jC1OwO4hoB6SaldUCS9mhZKFLshyvzkpiIHe/o5Tc58chYDWPQU
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Aug 2016 20:25:46.9214 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR03MB2689
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.33.103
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
X-List-Received-Date: Sat, 13 Aug 2016 20:25:57 -0000

My thought is to add a new command "partuuid" which takes a=20
drive&partition string and sets an environment variable to the partition=20
uuid (grub "partuuid" by default). Since grub always calls the load=20
drive "hd0" this can then be passed directly to the kernel as a command=20
line for the rootfs in many cases. Or search could be used to find the=20
drive and partuuid could be used to make it palatable to the kernel. For=20
example:

menuentry "Buildroot" {
     set root=3D(hd0,gpt1)
     partuuid $root partuuid
     linux /boot/bzImage root=3DPARTUUID=3D$partuuid rootfstype=3Dext4=20
console=3Dtty1 quiet splash=3Dsilent
}

Below is my first pass at a solution. It's really pseudo code since I=20
have not even tried to compile it yet. I was just getting familiar with=20
the grub environment since I've never tinkered with it before. Lot's of=20
cut and paste but I think it's pretty close.

Steve Kenton


/*
GUIDs are usually stored as 128-bit BE values, and are commonly=20
displayed as 32 hexadecimal digits
most commonly written in text as a sequence of hexadecimal digits=20
separated into five groups, such as:

     3F2504E0-4F89-41D3-9A0C-0305E82C3301

This text notation contains the following fields, separated by hyphens:
Hex digits     Description
8     Data1
4     Data2
4     Data3
4     Initial two bytes from Data4
12     Remaining six bytes from Data4

For the first three fields, the most significant digit is on the left.=20
The last two fields are treated as eight separate bytes, each having=20
their most significant digit on the left, and they follow each other=20
from left to right. Note that the digit order of the fourth field may be=20
unexpected, since it is treated differently from the other fields in the=20
structure. This is sometimes known as "registry format".
*/

int main(int argc, char **argv) // example usage: partuuid "hd0,gpt1"=20
partuuid
{

     char *name, *partnum, *var;
     int number; // the partition # of interest
     grub_disk_t disk;
     grub_err_t err;

     auto int NESTED_FUNC_ATTR find_partuuid(grub_disk_t disk, const=20
grub_partition_t p);
     int NESTED_FUNC_ATTR find_partuuid(grub_disk_t disk, const=20
grub_partition_t p)
     {
         struct grub_gpt_partentry entry;
         int ret =3D true; // keep looking

         if (grub_disk_read(disk, p->offset, p->index, sizeof(entry),=20
&entry))
             ret =3D false; // EOF
         else if (p->number =3D=3D number) // number and var are in scope=20
from the outer function
         {
             char partuuid[37]; // 32 hex digits, 4 dashes and a NUL

             partuuid =3D grub_xasprintf=20
("%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X", // need to double=20
check caps and endian-ness issues
             grub_be_to_cpu32 (*(grub_uint32_t *) &entry.guid[0]),
             grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[4]),
             grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[6]),
             entry.guid[7], entry.guid[8], // endian-ness does not=20
matter for single bytes
             entry.guid[9], entry.guid[10], entry.guid[10],=20
entry.guid[10], entry.guid[10], entry.guid[10], entry.guid[10]);
             err =3D grub_set_env(var, partuuid); // need to error check
             ret =3D false; // found it, all done
         }

         return ret;
     }

     // Split disk and partition from the name string and get=20
environment variable name - need to error check
     name =3D argv[1];
     partnum =3D grub_strchr(name, ',') + 1;
     var =3D argv[2]; // should default to "partuuid" if not supplied
     while (*partnum && grub_isalpha(*partnum))
         partnum++;
     number =3D grub_strtoul(partnum, (char **) &partnum, 0) - 1; // need=20
to look at this function
     if (disk =3D grub_disk_open(name)) // ignores partition if present in=
=20
name string, NULL on failure
         err =3D grub_gpt_partition_map_iterate(disk, find_partuuid);

     return 0;
}


On 08/13/2016 06:40 PM, Andrei Borzenkov wrote:
> 13.08.2016 20:30, adrian15 =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> What's your use case?
>>
> Well, this has been requested before and this is supported by Linux
> kernel. So as long as this does not increase core modules size (i.e. is
> done outside of partition probing core) I think it will be OK.
>
>> adrian15
>>
>> El 12/08/16 a las 16:11, Steve Kenton escribi=C3=B3:
>>> As far as I can tell there is no search module that can be used to get
>>> the partuuid at boot time given a grub root device such as (hd0,gtp1). =
I
>>> think is would be a useful addition since the resulting partuuid could
>>> be passed directly to the kernel as root=3DPARTUUID=3Dxxx and it does n=
ot
>>> seem like it should be hard to do. Am I missing something obvious? And,
>>> before I jump end the deep end of the pool and try to write it, is
>>> anyone else working on something similar?
>>>
> There was recent patch series that adds support for user-space
> grub-probe. Would be good if implementation can be shared. I do not want
> to add any special code to handle partitions UUID to core as this is
> very special case of really one partition type only, used infrequently
> and can be entirely handled by usual device iteration.
>
>>> Not subscribed, please cc me on reply.
>>>
> Not sure why, but whatever reply I chose Thunderbird and Gmail only
> reply to list.
>


