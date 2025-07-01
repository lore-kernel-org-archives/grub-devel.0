Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C17EFC7EE30
	for <grub-devel@archiver.kernel.org>; Tue,  1 Jul 2025 16:43:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWe45-0008Be-Eb; Tue, 01 Jul 2025 12:42:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uWe3w-0008An-Vo
 for grub-devel@gnu.org; Tue, 01 Jul 2025 12:42:31 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uWe3m-000192-OF
 for grub-devel@gnu.org; Tue, 01 Jul 2025 12:42:26 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 561DgL4X028945;
 Tue, 1 Jul 2025 16:42:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=rvTwbsqiIf46TpUN1ZBHrRt/bjIRr2
 4MSBD2CRYyJ90=; b=FhSe3tiLSSkzpiNV27qakSPI0tnwfrJgNhQQ2etXlH6VI8
 S4/KdmNXeRl7qsENIsRiu14B2EhaKxVkUYKUSokoFDYbXWZJZ1lywOFBfg0SR0oB
 Y9CUFjZ2fXEhoEeJZQecvUbpjpyt3NdMM6BJN+h4iqjx1sq8YgpW4SOjUR1rtoPO
 0ohMdCrlQiKY/xp7Dhiey1RsoOt0hGLTPZaRzbHzxxaMWm9ChH4EgoF8wHdudUZe
 yl/hAS5suM/G5GMKY/EvDdffDksw1HTlnjgKc8gHyiAfNQ5+SKUQwlIpEWb/8amR
 IPV97Hfx7p0C9lQ9r8h7QHNc58j27lNnej2SHPjg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47j7wrgnm7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Jul 2025 16:42:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 561FKYxB021117;
 Tue, 1 Jul 2025 16:42:08 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47jtqubpgx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Jul 2025 16:42:08 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 561Gg4i060555526
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 1 Jul 2025 16:42:04 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C23072004B;
 Tue,  1 Jul 2025 16:42:04 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A21E20040;
 Tue,  1 Jul 2025 16:42:01 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.204])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  1 Jul 2025 16:42:00 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <89A01B5A-018F-4BA1-BCB6-AC20A55C5E82@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v3 17/25] ieee1275: Platform Keystore (PKS) Support
Date: Tue, 1 Jul 2025 22:11:48 +0530
In-Reply-To: <20250630152838.ktkgqtamgufpiybw@tomti.i.net-space.pl>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, msuchanek@suse.com,
 mlewando@redhat.com, glin@suse.com, stefanb@linux.ibm.com
To: Daniel Kiper <dkiper@net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-18-sudhakar@linux.ibm.com>
 <20250630152838.ktkgqtamgufpiybw@tomti.i.net-space.pl>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=E/PNpbdl c=1 sm=1 tr=0 ts=68640fe1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=tV8Z2FTLrImqBYfU1dIA:9
 a=QEXdDO2ut3YA:10 a=G26UlUXFofPfGo2lG-cA:9
 a=Tc14nntHi5dAX9yq:21 a=_W_S_7VecoQA:10
X-Proofpoint-GUID: VmOB0StsezqV_vsT-pveTkHW9L0GSk6M
X-Proofpoint-ORIG-GUID: VmOB0StsezqV_vsT-pveTkHW9L0GSk6M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzAxMDExMCBTYWx0ZWRfXwZU1/d6JKu2A
 cgSXS/GWtoAydjq5d66zUhn4XsXj28Q7pqZkYNLuj2QsdNIDXLuUFfHJ+1HzAlX+nCD5Ed30NqL
 /JS1xQyRa1NQs9dA0gGXsbiR0nspFy0mE2N62J67xkcQpgDfzLebvi7H7n7HGRPCJdwaQ2TvYyT
 a8QeAXvaJVh6bZ0AH4UDdhnadqkPM3JxZXpIqEFsf+eRbU2BZkG2q20xTAzw9dc6yB/AkRC/Ezo
 6XxcRBj+JyQ8PFku+OQsRy2x/mCQSMJ2SbaKNnV3TXyGCZuQUpfWBpdmIYNwL6cGu4uHVrSmORo
 vDM2C/uIra6A9JcmENXmtAQy/6KGHDHHAOiq+CWvwbd5RzlFlOrTfXQsgzTmDDnOuqMVNYjw3+o
 fGk4xcSr0RNRhyUWPoSn2vQLNuwgGYyGea8DxsHJDNZT/WDQdlUfPb9lP0MWUXgOLzc7Mo+S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-01_02,2025-06-27_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0
 bulkscore=0 priorityscore=1501 phishscore=0 suspectscore=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 clxscore=1015 adultscore=0 impostorscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507010110
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6100159703226057850=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============6100159703226057850==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_D3DA28BC-3E90-41A1-A8E4-DDC316D16C65"


--Apple-Mail=_D3DA28BC-3E90-41A1-A8E4-DDC316D16C65
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi Daniel,

Thanks a lot for your review.

> On 30 Jun 2025, at 8:58=E2=80=AFPM, Daniel Kiper <dkiper@net-space.pl> =
wrote:
>=20
> On Tue, Jun 10, 2025 at 09:20:51PM +0530, Sudhakar wrote:
>> From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
>>=20
>> enhancing the infrastructure to enable the Platform Keystore (PKS) =
feature,
>> which provides access to the SB VERSION, DB, and DBX secure boot =
variables
>> from PKS.
>>=20
>> Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
>> Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
>> Reviewed-by: Avnish Chouhan <avnish@linux.ibm.com>
>> ---
>> grub-core/Makefile.am                      |   1 +
>> grub-core/Makefile.core.def                |   1 +
>> grub-core/kern/powerpc/ieee1275/ieee1275.c | 141 =
+++++++++++++++++++++
>> include/grub/powerpc/ieee1275/ieee1275.h   |  18 +++
>> 4 files changed, 161 insertions(+)
>> create mode 100644 grub-core/kern/powerpc/ieee1275/ieee1275.c
>>=20
>> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
>> index e50db8106..b516e139b 100644
>> --- a/grub-core/Makefile.am
>> +++ b/grub-core/Makefile.am
>> @@ -241,6 +241,7 @@ KERNEL_HEADER_FILES +=3D =
$(top_builddir)/include/grub/machine/kernel.h
>> endif
>>=20
>> if COND_powerpc_ieee1275
>> +KERNEL_HEADER_FILES +=3D =
$(top_srcdir)/include/grub/powerpc/ieee1275/ieee1275.h
>> KERNEL_HEADER_FILES +=3D =
$(top_srcdir)/include/grub/ieee1275/ieee1275.h
>> KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/ieee1275/alloc.h
>> KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/terminfo.h
>> diff --git a/grub-core/Makefile.core.def =
b/grub-core/Makefile.core.def
>> index 94492c431..52d2fe491 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -328,6 +328,7 @@ kernel =3D {
>>   extra_dist =3D video/sis315_init.c;
>>   mips_loongson =3D commands/keylayouts.c;
>>=20
>> +  powerpc_ieee1275 =3D kern/powerpc/ieee1275/ieee1275.c;
>>   powerpc_ieee1275 =3D kern/powerpc/cache.S;
>>   powerpc_ieee1275 =3D kern/powerpc/dl.c;
>>   powerpc_ieee1275 =3D kern/powerpc/compiler-rt.S;
>> diff --git a/grub-core/kern/powerpc/ieee1275/ieee1275.c =
b/grub-core/kern/powerpc/ieee1275/ieee1275.c
>> new file mode 100644
>> index 000000000..4746b6249
>> --- /dev/null
>> +++ b/grub-core/kern/powerpc/ieee1275/ieee1275.c
>> @@ -0,0 +1,141 @@
>> +/* of.c - Access the Open Firmware client interface.  */
>=20
> s/of.c// or s/of.c/ieee1275.c/?

Sure. Will change it
>=20
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2003,2004,2005,2007,2008,2009  Free Software =
Foundation, Inc.
>> + *  Copyright (C) 2020, 2021, 2022, 2023, 2024, 2025 IBM Corporation
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as =
published by
>> + *  the Free Software Foundation, either version 3 of the License, =
or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public =
License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +#include <grub/ieee1275/ieee1275.h>
>> +#include <grub/powerpc/ieee1275/ieee1275.h>
>> +#include <grub/misc.h>
>> +
>> +#define IEEE1275_CELL_INVALID ((grub_ieee1275_cell_t) - 1)
>=20
> I can see this defined and used in the =
grub-core/kern/ieee1275/ieee1275.c.
> Why cannot you define GRUB_IEEE1275_CELL_INVALID in =
include/grub/ieee1275/ieee1275.h
> somewhere around GRUB_IEEE1275_CELL_FALSE/GRUB_IEEE1275_CELL_TRUE and
> use here and in grub-core/kern/ieee1275/ieee1275.c?

Sure. Will do it.
>=20
>> +int
>> +grub_ieee1275_test (const char *name, grub_ieee1275_cell_t *missing)
>=20
> Where are these functions used? Without that knowledge it is difficult
> to say they are correct or not including return values types. I think
> this patch should be merged with patch which call this functions.
>=20
These functions used by Patch -18 ([PATCH v3 18/25] ieee1275: Read the =
DB and DBX secure boot variables)
Still do you think it should be merged with Patch -18.


>> +{
>> +  struct test_args
>> +  {
>> +    struct grub_ieee1275_common_hdr common;
>> +    grub_ieee1275_cell_t name;
>> +    grub_ieee1275_cell_t missing;
>> +  } args;
>> +
>> +  INIT_IEEE1275_COMMON (&args.common, "test", 1, 1);
>> +  args.name =3D (grub_ieee1275_cell_t) name;
>> +
>> +  if (IEEE1275_CALL_ENTRY_FN (&args) =3D=3D -1)
>> +    return -1;
>> +
>> +  if (args.missing =3D=3D IEEE1275_CELL_INVALID)
>> +    return -1;
>> +
>> +  *missing =3D args.missing;
>> +
>> +  return 0;
>> +}
>>=20
>> +int
>> +grub_ieee1275_pks_max_object_size (grub_size_t *result)
>=20
> Ditto and below=E2=80=A6
>=20

Thanks
Sudhakar

>> +{
>> +  struct mos_args
>> +  {
>> +    struct grub_ieee1275_common_hdr common;
>> +    grub_ieee1275_cell_t size;
>> +  } args;
>> +
>> +  INIT_IEEE1275_COMMON (&args.common, "pks-max-object-size", 0, 1);
>> +
>> +  if (IEEE1275_CALL_ENTRY_FN (&args) =3D=3D -1)
>> +    return -1;
>> +
>> +  if (args.size =3D=3D IEEE1275_CELL_INVALID)
>> +    return -1;
>> +
>> +  *result =3D args.size;
>> +
>> +  return 0;
>> +}
>=20
> Daniel


--Apple-Mail=_D3DA28BC-3E90-41A1-A8E4-DDC316D16C65
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;">Hi =
Daniel,<div><br></div><div>Thanks a lot for your review.<br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 30 Jun 2025, at 8:58=E2=80=AFPM, Daniel Kiper =
&lt;dkiper@net-space.pl&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><meta charset=3D"UTF-8"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">On Tue, Jun 10, 2025 at 09:20:51PM +0530, =
Sudhakar wrote:</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Helvetica; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">From: Sudhakar Kuppusamy =
&lt;sudhakar@linux.ibm.com&gt;<br><br>enhancing the infrastructure to =
enable the Platform Keystore (PKS) feature,<br>which provides access to =
the SB VERSION, DB, and DBX secure boot variables<br>from =
PKS.<br><br>Signed-off-by: Sudhakar Kuppusamy =
&lt;sudhakar@linux.ibm.com&gt;<br>Reviewed-by: Stefan Berger =
&lt;stefanb@linux.ibm.com&gt;<br>Reviewed-by: Avnish Chouhan =
&lt;avnish@linux.ibm.com&gt;<br>---<br>grub-core/Makefile.am =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;&nbsp;1 =
+<br>grub-core/Makefile.core.def =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;| &nbsp;&nbsp;1 =
+<br>grub-core/kern/powerpc/ieee1275/ieee1275.c | 141 =
+++++++++++++++++++++<br>include/grub/powerpc/ieee1275/ieee1275.h =
&nbsp;&nbsp;| &nbsp;18 +++<br>4 files changed, 161 =
insertions(+)<br>create mode 100644 =
grub-core/kern/powerpc/ieee1275/ieee1275.c<br><br>diff --git =
a/grub-core/Makefile.am b/grub-core/Makefile.am<br>index =
e50db8106..b516e139b 100644<br>--- a/grub-core/Makefile.am<br>+++ =
b/grub-core/Makefile.am<br>@@ -241,6 +241,7 @@ KERNEL_HEADER_FILES +=3D =
$(top_builddir)/include/grub/machine/kernel.h<br>endif<br><br>if =
COND_powerpc_ieee1275<br>+KERNEL_HEADER_FILES +=3D =
$(top_srcdir)/include/grub/powerpc/ieee1275/ieee1275.h<br>KERNEL_HEADER_FI=
LES +=3D =
$(top_srcdir)/include/grub/ieee1275/ieee1275.h<br>KERNEL_HEADER_FILES +=3D=
 $(top_srcdir)/include/grub/ieee1275/alloc.h<br>KERNEL_HEADER_FILES +=3D =
$(top_srcdir)/include/grub/terminfo.h<br>diff --git =
a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>index =
94492c431..52d2fe491 100644<br>--- a/grub-core/Makefile.core.def<br>+++ =
b/grub-core/Makefile.core.def<br>@@ -328,6 +328,7 @@ kernel =3D =
{<br>&nbsp;&nbsp;extra_dist =3D =
video/sis315_init.c;<br>&nbsp;&nbsp;mips_loongson =3D =
commands/keylayouts.c;<br><br>+ &nbsp;powerpc_ieee1275 =3D =
kern/powerpc/ieee1275/ieee1275.c;<br>&nbsp;&nbsp;powerpc_ieee1275 =3D =
kern/powerpc/cache.S;<br>&nbsp;&nbsp;powerpc_ieee1275 =3D =
kern/powerpc/dl.c;<br>&nbsp;&nbsp;powerpc_ieee1275 =3D =
kern/powerpc/compiler-rt.S;<br>diff --git =
a/grub-core/kern/powerpc/ieee1275/ieee1275.c =
b/grub-core/kern/powerpc/ieee1275/ieee1275.c<br>new file mode =
100644<br>index 000000000..4746b6249<br>--- /dev/null<br>+++ =
b/grub-core/kern/powerpc/ieee1275/ieee1275.c<br>@@ -0,0 +1,141 @@<br>+/* =
of.c - Access the Open Firmware client interface. =
&nbsp;*/<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">s/of.c// or s/of.c/ieee1275.c/?</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: =
none;"></div></blockquote><div><br></div>Sure. Will change =
it<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, =
0); font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Helvetica; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+/*<br>+ * &nbsp;GRUB &nbsp;-- &nbsp;GRand =
Unified Bootloader<br>+ * &nbsp;Copyright (C) =
2003,2004,2005,2007,2008,2009 &nbsp;Free Software Foundation, Inc.<br>+ =
* &nbsp;Copyright (C) 2020, 2021, 2022, 2023, 2024, 2025 IBM =
Corporation<br>+ *<br>+ * &nbsp;GRUB is free software: you can =
redistribute it and/or modify<br>+ * &nbsp;it under the terms of the GNU =
General Public License as published by<br>+ * &nbsp;the Free Software =
Foundation, either version 3 of the License, or<br>+ * &nbsp;(at your =
option) any later version.<br>+ *<br>+ * &nbsp;GRUB is distributed in =
the hope that it will be useful,<br>+ * &nbsp;but WITHOUT ANY WARRANTY; =
without even the implied warranty of<br>+ * &nbsp;MERCHANTABILITY or =
FITNESS FOR A PARTICULAR PURPOSE. &nbsp;See the<br>+ * &nbsp;GNU General =
Public License for more details.<br>+ *<br>+ * &nbsp;You should have =
received a copy of the GNU General Public License<br>+ * &nbsp;along =
with GRUB. &nbsp;If not, see &lt;http://www.gnu.org/licenses/&gt;.<br>+ =
*/<br>+#include &lt;grub/ieee1275/ieee1275.h&gt;<br>+#include =
&lt;grub/powerpc/ieee1275/ieee1275.h&gt;<br>+#include =
&lt;grub/misc.h&gt;<br>+<br>+#define IEEE1275_CELL_INVALID =
((grub_ieee1275_cell_t) - 1)<br></blockquote><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">I can =
see this defined and used in the =
grub-core/kern/ieee1275/ieee1275.c.</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">Why =
cannot you define GRUB_IEEE1275_CELL_INVALID in =
include/grub/ieee1275/ieee1275.h</span><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">somewhere around =
GRUB_IEEE1275_CELL_FALSE/GRUB_IEEE1275_CELL_TRUE and</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">use here and in =
grub-core/kern/ieee1275/ieee1275.c?</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote><div><br></div>Sure. Will do =
it.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Helvetica; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+int<br>+grub_ieee1275_test (const char *name, =
grub_ieee1275_cell_t *missing)<br></blockquote><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">Where =
are these functions used? Without that knowledge it is =
difficult</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Helvetica; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">to say they are correct =
or not including return values types. I think</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">this patch should be merged with patch =
which call this functions.</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote><div style=3D"orphans: 2; =
widows: 2;">These functions used by Patch -18 <font color=3D"#1f2328" =
face=3D"Monaspace Neon, ui-monospace, SFMono-Regular, SF Mono, Menlo, =
Consolas, Liberation Mono, monospace"><span style=3D"caret-color: =
rgb(31, 35, 40); font-size: 14px; white-space-collapse: preserve; =
background-color: rgb(255, 255, 255);">(</span></font><span =
style=3D"color: rgba(0, 0, 0, 0.85); font-family: &quot;Helvetica =
Neue&quot;;">[PATCH v3 18/25] ieee1275: Read the DB and DBX secure boot =
variables)</span></div></div><div><div style=3D"orphans: 2; widows: =
2;">Still do you think it should be merged with Patch -18.</div><div =
style=3D"orphans: 2; widows: 2;"><br></div><div style=3D"orphans: 2; =
widows: 2;"><br></div><blockquote type=3D"cite"><blockquote type=3D"cite" =
style=3D"font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;">+{<br>+ =
&nbsp;struct test_args<br>+ &nbsp;{<br>+ &nbsp;&nbsp;&nbsp;struct =
grub_ieee1275_common_hdr common;<br>+ =
&nbsp;&nbsp;&nbsp;grub_ieee1275_cell_t name;<br>+ =
&nbsp;&nbsp;&nbsp;grub_ieee1275_cell_t missing;<br>+ &nbsp;} =
args;<br>+<br>+ &nbsp;INIT_IEEE1275_COMMON (&amp;args.common, "test", 1, =
1);<br>+ &nbsp;args.name =3D (grub_ieee1275_cell_t) name;<br>+<br>+ =
&nbsp;if (IEEE1275_CALL_ENTRY_FN (&amp;args) =3D=3D -1)<br>+ =
&nbsp;&nbsp;&nbsp;return -1;<br>+<br>+ &nbsp;if (args.missing =3D=3D =
IEEE1275_CELL_INVALID)<br>+ &nbsp;&nbsp;&nbsp;return -1;<br>+<br>+ =
&nbsp;*missing =3D args.missing;<br>+<br>+ &nbsp;return =
0;<br>+}<br><br>+int<br>+grub_ieee1275_pks_max_object_size (grub_size_t =
*result)<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">Ditto =
and below=E2=80=A6</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: =
none;"><br></blockquote><div><br></div>Thanks</div><div>Sudhakar<br><br><b=
lockquote type=3D"cite"><div><blockquote type=3D"cite" =
style=3D"font-family: Helvetica; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;">+{<br>+ =
&nbsp;struct mos_args<br>+ &nbsp;{<br>+ &nbsp;&nbsp;&nbsp;struct =
grub_ieee1275_common_hdr common;<br>+ =
&nbsp;&nbsp;&nbsp;grub_ieee1275_cell_t size;<br>+ &nbsp;} =
args;<br>+<br>+ &nbsp;INIT_IEEE1275_COMMON (&amp;args.common, =
"pks-max-object-size", 0, 1);<br>+<br>+ &nbsp;if (IEEE1275_CALL_ENTRY_FN =
(&amp;args) =3D=3D -1)<br>+ &nbsp;&nbsp;&nbsp;return -1;<br>+<br>+ =
&nbsp;if (args.size =3D=3D IEEE1275_CELL_INVALID)<br>+ =
&nbsp;&nbsp;&nbsp;return -1;<br>+<br>+ &nbsp;*result =3D =
args.size;<br>+<br>+ &nbsp;return 0;<br>+}<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline =
!important;">Daniel</span></div></blockquote></div><br></div></body></html=
>=

--Apple-Mail=_D3DA28BC-3E90-41A1-A8E4-DDC316D16C65--



--===============6100159703226057850==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6100159703226057850==--


