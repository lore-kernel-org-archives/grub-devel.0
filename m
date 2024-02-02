Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94CBDC4828E
	for <grub-devel@archiver.kernel.org>; Fri,  2 Feb 2024 09:59:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rVqJQ-0005Tw-AC; Fri, 02 Feb 2024 04:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rVqJO-0005S6-E1
 for grub-devel@gnu.org; Fri, 02 Feb 2024 04:58:18 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rVqJL-0007DG-Jv
 for grub-devel@gnu.org; Fri, 02 Feb 2024 04:58:18 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.17.1.24/8.17.1.24) with ESMTP id
 4121Vpqa019101
 for <grub-devel@gnu.org>; Fri, 2 Feb 2024 01:58:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 from:to:subject:date:message-id:content-type:mime-version; s=
 proofpoint20171006; bh=wczihXib9wYfRD6OPnkF5aF6Quh7sI3gZOULPx+74
 aM=; b=pH/kOlpWz2qYBkDhM8gpZHsNg2LiYdAqglor637CAEuDTG0ePihvgIt/m
 yYQGTLbc20EIsayjd+NrgTE+HFT0rjvOV5h71opXDbuI18Wogv1fIiJIxFwDeKJP
 VNpwL2TH88Vimyyg8jdIDFTvdCAte7lwfxI0K//DlRsG3liFiK6u63bu90BDatPi
 3UF4NF1d3cFSpzndPxOrphRQRRtvjuLXP3NtyaevNJVghU1/b24IXYFNWqlJZCxg
 UYAVHMaY8Fodm8DIGKVg8BIZZ74ovU67g4Syqzg8z4te5XUIR8dRup5+A5L0HIa0
 QUu16dHb7fRU8z7Jd6/SXxLBABSew==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazlp17010002.outbound.protection.outlook.com
 [40.93.14.2])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 3w0ptf8py3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 02 Feb 2024 01:58:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lTT8xwRvGz5e3ZY6eRIjqCaBUwewsE5w0zKB8YdyFYWyeqiPpM55IINiDz10mkWmoyQtDJoLSSfbApX1ruceSEhBiJObYAsPXRH6o2my7bjOMyF6cVW2HYZunnVzfhpDAQjI52i4xdCVn4+O17juHZ31SPwuicJhqrKT4NwKD8RsF6MsVk3WyGOhQRH/ZmRURT1UvFWHtLsmuTvU3Si0xnRzFwuifg8OonFr0eKL6ghPMhASKUc+TxG1LLGkcOncw2V2EAfoPgdcJgXdN/zRsMY3elC+RpwXxjIXHS/YoFOeraF+jaiKCGxKicWKkWZjJ8HDZFVhbxpV2+u6MD5pHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wczihXib9wYfRD6OPnkF5aF6Quh7sI3gZOULPx+74aM=;
 b=bwXkL5OpEwYQvvJueiPpppoTadXbZMWvbeavFQSIizAkQ/Fdz6kzuyLc1iF4xC2tjVd1v16CX98wsysxmx05owiFwQtPnWKI15+MAaP2ARIPXE3r1+crlOA8Od219n//OU4HtHVHrH9eizcb2a+atz1dQKA8Au6a2Hqby4KlqVhy5u7WgKZK0jV9L1IygqoIiORNysTEZqy9RnkRXU8XRaEFPdqOORbzEsot56th9cy1jAhrqIxIsUme84qR7NiRLvW9z3/U400rl2xv4uNUjZ299ABlDRFknltjFyjIYzLQVR8qJvPt6GMOTLGvtitmStrUpJ+JvG2+4u/6KDFQKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wczihXib9wYfRD6OPnkF5aF6Quh7sI3gZOULPx+74aM=;
 b=Q5fg5d4CD2hLZqpOIU62sCRSj/Q7kGFyP264Hk7oZzcZLFXmJYa8pQcQJx8wqsMSPDc7uEwzVBGAIW4u0kCal8h4mKS931GLNkzrhtnBVTJuWkDK2LG9LtkxUP+5ZQ6AD4KVod6urt/3NS/fI/ngF9pF81atpbkRPvBpWOlennIkbN8sn9CBAxCeHzxX2s3zs14LPfKs8onSvyLdwnPVQvhpxIETStEPF5UyRoZsMEmWISyA0fwgc8MizkdFV0mZ5Nwk1BW/p4KF/Kq2vdowLFJ66rl4pq00ZrFu+TprZimF14NNBONsw/QPFINsntYwG3ezd2LPosoyMLNMcthXJA==
Received: from DM8PR02MB8121.namprd02.prod.outlook.com (2603:10b6:8:1a::12) by
 PH7PR02MB9290.namprd02.prod.outlook.com (2603:10b6:510:276::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7202.34; Fri, 2 Feb
 2024 09:58:07 +0000
Received: from DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::bb67:168b:2115:98fa]) by DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::bb67:168b:2115:98fa%3]) with mapi id 15.20.7249.027; Fri, 2 Feb 2024
 09:58:06 +0000
From: Simon Rowe <simon.rowe@nutanix.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Proposal: disaggregated kernel parameters for Linux
Thread-Topic: Proposal: disaggregated kernel parameters for Linux
Thread-Index: AQHaVb3nC6bMgDp1sE6uEzD42Am9EA==
Date: Fri, 2 Feb 2024 09:58:06 +0000
Message-ID: <DM8PR02MB81213099379C2829D48782AB93422@DM8PR02MB8121.namprd02.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8121:EE_|PH7PR02MB9290:EE_
x-ms-office365-filtering-correlation-id: b6a76889-92fd-42ce-c3ea-08dc23d57467
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: cOyI/NFFoZnNUjSLSzX1CjNe9PALReD4wO2JzJkNNxggnGyatLpqm27eYU2XZB8bAHbeObE7UB6bydR7OIh74ePZxbTi9AnBwZ9+frSEyHNHeUUT6vT50kAVDlOo5MYfR8lT6vz9mmFWLA1BbxXco3CYuznHvOGmfqZZp0fyzSPOUyLsQyIwWG+O2TqUBkEFy4oupeRQDH5ejMdcXltRszciqNdH3eIe40BFLXShLyCnrcfAh0Fbu1Rf4UW1sCR4WUidldOnlQ7RFq766LchIARPGaG7hOUhJgNGn4KbMVa1ynrJ3pOOmMhPNv0puU3IjNjor7BtT6qZ6q4c+IAmIYmcD6WOM0LVZRAlbdJxTFXYiTv3MfmWtiWVNzKEPazfhmHCzI+qMgoBoa54c2CzE78LuUQ+AMwHAZMibXd1BRLGnyZwkdTnyxkjAM2mgaUtUJUIQw9/OCPR0WLYL0RyWX5Lf2xDJTTUF8ZFY2q1PNt25vzhEZeEI0jJPHwVtvYf2jVMXofHbByitQuL0P9rwKJQjyUVUXPOlYappX08SG5eNwUSYlTg7kqkNaJiXO4ZJWvHvQmYtKRoU3m1wuci8YRCNRhSe3q02o6PCv+Zh+4Fc6SHKtIsyuwWOlEtzbQ90GJaaZhjDXnwCAIZVwpXUQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR02MB8121.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(346002)(366004)(396003)(136003)(39860400002)(230922051799003)(186009)(1800799012)(451199024)(64100799003)(83380400001)(41300700001)(26005)(38100700002)(122000001)(66556008)(6506007)(8936002)(52536014)(2906002)(44832011)(8676002)(478600001)(5660300002)(66476007)(64756008)(7696005)(6916009)(66446008)(66946007)(91956017)(316002)(76116006)(9686003)(71200400001)(38070700009)(3613699003)(86362001)(33656002)(55016003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?R5jfeJ1xvdZlB9Bm6ea15zpmmrJCiJ4FBwYsSfjEmmiyn+6C+/QKjcqp?=
 =?Windows-1252?Q?zEt9DS5p1h+AMh1Y67kXYnfBvC9PNJyWOcGUPxhIyBl4XzTay3RW4g4W?=
 =?Windows-1252?Q?qVhH+g2PIYaI8urJ6O8l+usGhh9t0Swuq+6J03PAwqO4m66Fga7NCHri?=
 =?Windows-1252?Q?NpnT/gI5fK9BincvUcVf/f8j6przEN3iyApfVD50tB4foz9xAvbOU8X6?=
 =?Windows-1252?Q?l570hTruIlC+qEap8JglNHwnep8CYASQ62+Uqz2t94HJT+v/ihul42J6?=
 =?Windows-1252?Q?QFBTld9L9nMfWYOBabZm7FW6RRqOm7FK8JcfDcnA0lmXcSWoVnHenDmv?=
 =?Windows-1252?Q?nHglDINlQ5sUqT3g6H/oEgIJuSpYZNL6clK3AQ8MndOssw3h+lc/fota?=
 =?Windows-1252?Q?V/XC2nu0KyOI1SbH0LY4t2kdMYupfSQWPZP75WEdrf9dVFcR7LfKvwd2?=
 =?Windows-1252?Q?gB7hoMY/NcaW6MDz6xCYwgvG040gEyZC96euanYGeksLgfFWzPcwMl7r?=
 =?Windows-1252?Q?8ToRMb7a+DY/ipGVRa4oIKYFvR6Llp2i/NBj1Bos1PINbqNTCJIHXA2F?=
 =?Windows-1252?Q?o9NmJLbw6x0BurD6nzRzskcaI95Ux4ULNM9bT9M5xvnsb9zYkOXB8ZeE?=
 =?Windows-1252?Q?ejdFiLFX2zDstOqsdCV8ZzDq5hYySilbD+P7nNtg5OrTGJuJKo6c0xQN?=
 =?Windows-1252?Q?knUjRgGrawcxiejpKU8UAsk/vAwy5DBCm6JHCVkdx9euJnzn265A27mD?=
 =?Windows-1252?Q?LeBKgRGQ+wznK2SWy+7oHvPokDgAunqnKOa+6YYlzhSzgDOuOy/7jTZi?=
 =?Windows-1252?Q?FmWPOmbOyqoXX/mjl303gk0utulfWoijbQ/N373eAk7LIDf+KWETTHvy?=
 =?Windows-1252?Q?JSsGxbh3NfvmqLBks5zt+U6xOvS24TNPbvIvXezdwhy65zZU2RighBY1?=
 =?Windows-1252?Q?eVRN5R43HoKwB5CVqbk7kYIQGH2a8fb8gg8ZpeyAjDcoNEVn3aLrIxDe?=
 =?Windows-1252?Q?z6x9OiPLURgFSH1oFOEPnbXIb67gNNejhvOtETnGgW8lyDL+8kZ0XbL7?=
 =?Windows-1252?Q?c6ZRJRx3pZmz2TqffjEdhi1JWE9zOa6YYU3YX57mGMLKjzrrR5BdARB9?=
 =?Windows-1252?Q?vlzo6sBdVLwZfckY6bhG/LCh5oE2jjV26MuYVVj2Ud6A9y1yoZyuybrq?=
 =?Windows-1252?Q?xvV2ZeRX3u8op40qNnt6sQToItgqec54TcO8V2t0tY9kg+KMtdzj2ioI?=
 =?Windows-1252?Q?fXFjZ63b3nztd+x0R2xEchJvN0rqiiBWg7mi2+ZLqrvf5Qsud+TCgeuc?=
 =?Windows-1252?Q?QoRXVYRI20m06WCKZH5lXhMjCXNBwzJLJGZxgzM6d5WDDKV5X9xgET5i?=
 =?Windows-1252?Q?0bel9yMZ7jpDarsYEU3QYL5oFcoTjSJzdQRKamTYdcaNU4JaNnZiSnQP?=
 =?Windows-1252?Q?SpvwH3LxN5ti0hOCavq0q6TV33dh5Fu+aCwJpNDXNAkBpPXeDRWfu4Wk?=
 =?Windows-1252?Q?XYRSEhYrQiB7g42sWJRH57SFhTCn2R6/KD+Sli8PSak5fsRiePjeEwmY?=
 =?Windows-1252?Q?73UPAB+hyhAM1X8VjyYe40L8ZUWbP4SmZ+j3Wh/QLaDV2opBBCZyQ/wG?=
 =?Windows-1252?Q?MWRQ4fWUiqYW73XFJz4uUfnxSwtvs9qa2Q14YVhkYyGwanAXjgJayRFa?=
 =?Windows-1252?Q?l9o0r9aMe0KkOw/J+FsAI3s0mX3q16cf/YIkn8HBT9qLQHf2wvLu/g?=
 =?Windows-1252?Q?=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM8PR02MB8121.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6a76889-92fd-42ce-c3ea-08dc23d57467
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Feb 2024 09:58:06.7434 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WKcQpatHvo2X/pM1ss82wYIKVWTGW+m/YQ4isIxNvKw0joWgMeaedGzT38WhZWciOShxTRczakURpGy/N2ZE/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR02MB9290
X-Proofpoint-GUID: euMdFjzUGTlBDG9fBVjoBQIAD4VwFy3F
X-Proofpoint-ORIG-GUID: euMdFjzUGTlBDG9fBVjoBQIAD4VwFy3F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-02_04,2024-01-31_01,2023-05-22_02
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=simon.rowe@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.292,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2689760045799945488=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2689760045799945488==
Content-Language: en-GB
Content-Type: multipart/alternative;
	boundary="_000_DM8PR02MB81213099379C2829D48782AB93422DM8PR02MB8121namp_"

--_000_DM8PR02MB81213099379C2829D48782AB93422DM8PR02MB8121namp_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

I have a suggestion I=92d like to have feedback on regarding the management=
 of Linux kernel parameters.



Today the parameters for a Linux menu entry have to be specified in the GRU=
B_CMDLINE_LINUX entry of /etc/default/grub. These parameters cover a number=
 of purposes, not just the kernel (e.g. initrd, systemd etc). Changes need =
to be made for a variety of reasons and at different times, defining a new =
parameter (or changing an existing one) requires this single line to be upd=
ated. Doing so is awkward, to be idempotent you first have to check if the =
parameter is present, then you have to find the appropriate insertion point=
 (some parameters are sensitive to ordering).



Many userspace subsystems today use a collection of dropin files in one or =
more directories which are then read in a well-defined order to create a fi=
nal configuration definition. This has a number of advantages:



    * parameters can be grouped logically together

    * parameters can be packaged with their appropriate component

    * parameters can modified simply by updating a file (which can be done =
atomically)

    * ordering can be indicated by the name of the file (usually with a two=
 digit number prefix)

    * distinction can be made between distro defaults and values an adminis=
trator has chosen as overrides



This concept could be used by GRUB to build up the Linux kernel parameters =
dynamically when the config is generated.



Here=92s an example:



The installer deploys the file /usr/lib/kernel.d/50-console.conf



     console=3Dtty0



as a distro default. An admin can choose to deploy /etc/kernel.d/55-serial-=
console.conf with



    console=3DttyS1,115200



to add a serial console that=92s the default instead.



An example of replacement (rather than extension), the kdump package could =
install the file /usr/lib/kernel.d/10-crashdump.conf



    crashkernel=3Dauto



but the admin finds he needs more specific settings so he creates /etc/kern=
el.d/10-crashdump.conf with



    crashkernel=3D32G-96G:128M,96G-:256M



in this scenario the file within /etc/kernel.d/ entirely replaces the file =
of the same name in /usr/lib/kernel.d/.



Files could also contain comments to explain their purpose.



Of course this could also be utilized by other bootloaders (and would there=
fore make management of parameters consistent across different platforms).



I have a proof of concept for a specific usecase. If there=92s interest in =
this approach I can transform this into something more generic and send out=
 a set of patches.

Regards
Simon

--_000_DM8PR02MB81213099379C2829D48782AB93422DM8PR02MB8121namp_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns:m=3D"http://schemas.microsoft.com/of=
fice/2004/12/omml" xmlns=3D"http://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:"Helvetica Neue";
	panose-1:2 0 5 3 0 0 0 2 0 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;
	mso-ligatures:standardcontextual;
	mso-fareast-language:EN-US;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
p.p1, li.p1, div.p1
	{mso-style-name:p1;
	margin:0cm;
	font-size:10.0pt;
	font-family:"Helvetica Neue";}
p.p2, li.p2, div.p2
	{mso-style-name:p2;
	margin:0cm;
	font-size:10.0pt;
	font-family:"Helvetica Neue";}
span.apple-converted-space
	{mso-style-name:apple-converted-space;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;
	mso-fareast-language:EN-US;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style>
</head>
<body lang=3D"EN-GB" link=3D"#0563C1" vlink=3D"#954F72" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"p1">I have a suggestion I=92d like to have feedback on regardin=
g the management of Linux kernel parameters.<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">Today the parameters for a Linux menu entry have to be spec=
ified in the GRUB_CMDLINE_LINUX entry of /etc/default/grub. These parameter=
s cover a number of purposes, not just the kernel (e.g. initrd, systemd etc=
). Changes need to be made for a variety
 of reasons and at different times, defining a new parameter (or changing a=
n existing one) requires this single line to be updated. Doing so is awkwar=
d, to be idempotent you first have to check if the parameter is present, th=
en you have to find the appropriate
 insertion point (some parameters are sensitive to ordering).<o:p></o:p></p=
>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">Many userspace subsystems today use a collection of dropin =
files in one or more directories which are then read in a well-defined orde=
r to create a final configuration definition. This has a number of advantag=
es:<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
* parameters can be grouped logically together<o:p></o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
* parameters can be packaged with their appropriate component<o:p></o:p></p=
>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
* parameters can modified simply by updating a file (which can be done atom=
ically)<o:p></o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
* ordering can be indicated by the name of the file (usually with a two dig=
it number prefix)<o:p></o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
* distinction can be made between distro defaults and values an administrat=
or has chosen as overrides<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">This concept could be used by GRUB to build up the Linux ke=
rnel parameters dynamically when the config is generated.<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">Here=92s an example:<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">The installer deploys the file /usr/lib/kernel.d/50-console=
.conf<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp;&nbsp; &nbsp; <=
/span>console=3Dtty0<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">as a distro default. An admin can choose to deploy /etc/ker=
nel.d/55-serial-console.conf with<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
console=3DttyS1,115200<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">to add a serial console that=92s the default instead.<o:p><=
/o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">An example of replacement (rather than extension), the kdum=
p package could install the file /usr/lib/kernel.d/10-crashdump.conf<o:p></=
o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
crashkernel=3Dauto<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">but the admin finds he needs more specific settings so he c=
reates /etc/kernel.d/10-crashdump.conf with<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1"><span class=3D"apple-converted-space">&nbsp; &nbsp; </span>=
crashkernel=3D32G-96G:128M,96G-:256M<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">in this scenario the file within /etc/kernel.d/ entirely re=
places the file of the same name in /usr/lib/kernel.d/.<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">Files could also contain comments to explain their purpose.=
<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">Of course this could also be utilized by other bootloaders =
(and would therefore make management of parameters consistent across differ=
ent platforms).<o:p></o:p></p>
<p class=3D"p2"><o:p>&nbsp;</o:p></p>
<p class=3D"p1">I have a proof of concept for a specific usecase. If there=
=92s interest in this approach I can transform this into something more gen=
eric and send out a set of patches.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Regards<br>
Simon<o:p></o:p></p>
</div>
</body>
</html>

--_000_DM8PR02MB81213099379C2829D48782AB93422DM8PR02MB8121namp_--


--===============2689760045799945488==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2689760045799945488==--

