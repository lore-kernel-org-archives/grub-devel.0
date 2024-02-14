Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED28CC4829D
	for <grub-devel@archiver.kernel.org>; Wed, 14 Feb 2024 05:44:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ra83s-0000TR-TH; Wed, 14 Feb 2024 00:44:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@linux.ibm.com>)
 id 1ra83p-0000TE-V9
 for grub-devel@gnu.org; Wed, 14 Feb 2024 00:43:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@linux.ibm.com>)
 id 1ra83m-0005jY-R8
 for grub-devel@gnu.org; Wed, 14 Feb 2024 00:43:57 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 41E5ROWO010645; Wed, 14 Feb 2024 05:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=content-type :
 message-id : date : subject : to : cc : references : from : in-reply-to :
 mime-version; s=pp1; bh=VGuwPP6bHaBrtnMExQP4SA9OAatiqAFuvMNfjHOZwvY=;
 b=Ro0HNNaF3zFiugk+RNdxMtvI/+dcLQpZbK86Rne6XVJl4Mh510AvcAxhl8ldFuH6bRS9
 pQ3GIfmXvMFUdO6j7Jl4gWBy16bmKb5mWLBR9nDwVHGOloTFjDbTy4zsIq3DlCk50ydz
 EbJjaORQljzSLOykwvAX7+wU5GatQSfU+neoN9fB/kkADy7VTBUeEP1pUCXry1bbGfOQ
 O+eEah2gT8vc1mPOF/maPHZAqFOMljjgpg5an5O0l0FHGEtyrS5n1g+A3EspDH0Akbfh
 qrVWSplrHE3M08dHUdDykwIIBb/TPFjcV/i6n8bnW2VoBi8JSWokZw702ybktzx1tOqX 0Q== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w8qcr0agk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Feb 2024 05:43:50 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 41E5b5KE032614; Wed, 14 Feb 2024 05:43:49 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3w6kftm9ga-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Feb 2024 05:43:49 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 41E5hj1H10093066
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Feb 2024 05:43:47 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8CBB22004B;
 Wed, 14 Feb 2024 05:43:45 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A92AE20043;
 Wed, 14 Feb 2024 05:43:44 +0000 (GMT)
Received: from [9.43.60.189] (unknown [9.43.60.189])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 14 Feb 2024 05:43:44 +0000 (GMT)
Message-ID: <34650daf-00ff-4e0b-961e-20dbcf140121@linux.ibm.com>
Date: Wed, 14 Feb 2024 11:13:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Skip tests if tool/dependency is not installed
Content-Language: en-US
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20240130101813.599946-1-krishang@linux.ibm.com>
 <20240201152907.610834bb@crass-HP-ZBook-15-G2>
From: Krishan Gopal <krishang@linux.ibm.com>
In-Reply-To: <20240201152907.610834bb@crass-HP-ZBook-15-G2>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: hj9Ahd-VuArdUJi4TJtWUCy11aFOJtQs
X-Proofpoint-ORIG-GUID: hj9Ahd-VuArdUJi4TJtWUCy11aFOJtQs
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-13_16,2024-02-12_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 mlxlogscore=999 spamscore=0 bulkscore=0 phishscore=0 impostorscore=0
 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2402140043
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=krishang@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6586967929104941115=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============6586967929104941115==
Content-Type: multipart/alternative;
 boundary="------------4Qn18JHLhWGYlWUMEoyr1u3T"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------4Qn18JHLhWGYlWUMEoyr1u3T
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Glenn,

On 02/02/24 2:59 am, Glenn Washburn wrote:
> Hi Krishan,
>
> On Tue, 30 Jan 2024 04:18:13 -0600
> Krishan Gopal Saraswat<krishang@linux.ibm.com>  wrote:
>
>> Currently many tests ends up in an ERROR state due to the environment not
>> having relevant tools, majorly being due to different file systems.
>>
>> For example before this patch the ntfs test fails with the following error:
>>
>>      mkfs.ntfs not installed; cannot test ntfs.
>>      ERROR ntfs_test (exit status: 99)
>>
>> This was caused due to it returning 99 exit status, which represents ERROR.
>> If a particular tool is not installed/ dependecies not met, it should go to
>> SKIP state.
> This is working as intended. An exit code of 99 represents a "hard
> error"[1], which is not a normal error and indicates a failure that
> results from an improperly run test. This is to distinguish from errors
> that we actually care about resulting from properly run tests. A
> skipped test, exit code 77, are for tests that should not actually be
> run, as in the case of tests that do not apply to the target being
> used. This matters because those running tests should be notified that
> they are not properly running all the tests (usually due to lack of
> dependencies). Skipping those failing tests obscures this fact. The
> point of the test suite is to have all the tests run, not to only run
> the successful ones and ignore the rest.
>
> What problem does this patch actually solve?

Thanks for the review,

My view of SKIP/ERROR is the following.

Considering the following two conditions for SKIP: What ever not 
supported on a particular platform [powerPC]. For example NTFS file 
system is for Windows and not supported on Linux - in this case 
expecting a SKIP instead of ERROR Considering the following for ERROR: 
Expected tool is available but failed due to some error. This patch will 
help in getting the correct output for a test execution that is not 
supported.

Thanks,

Krishan

>
> Glenn
>
> [1]
> https://www.gnu.org/software/automake/manual/html_node/Scripts_002dbased-Testsuites.html
>
>> After this patch, ntfs test skips if the tool is not available, with the
>> following message:
>>
>>      mkfs.ntfs not installed; cannot test ntfs.
>>      SKIP ntfs_test (exit status: 77)
>>
>> Many such test cases had similar failures and have been modified to SKIP state.
>>
>> The following test cases also had similar failures and have been modified from
>> ERROR to SKIP state:
>>      hfsplus_test, ntfs_test, reiserfs_test, f2fs_test, nilfs2_test, romfs_test, exfat_test, udf_test, hfs_test, jfs_test, btrfs_test, zfs_test, xfs_test
>>
>> Signed-off-by: Krishan Gopal Saraswat<krishang@linux.ibm.com>
>> ---
>>   btrfs_test.in    | 2 +-
>>   exfat_test.in    | 2 +-
>>   f2fs_test.in     | 2 +-
>>   hfs_test.in      | 4 ++--
>>   hfsplus_test.in  | 2 +-
>>   jfs_test.in      | 2 +-
>>   nilfs2_test.in   | 2 +-
>>   ntfs_test.in     | 4 ++--
>>   reiserfs_test.in | 2 +-
>>   romfs_test.in    | 2 +-
>>   udf_test.in      | 2 +-
>>   xfs_test.in      | 2 +-
>>   zfs_test.in      | 2 +-
>>   13 files changed, 15 insertions(+), 15 deletions(-)
>>
>> diff --git a/btrfs_test.in b/btrfs_test.in
>> index 0d098c9..a07d2e5 100644
>> --- a/btrfs_test.in
>> +++ b/btrfs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.btrfs >/dev/null 2>&1; then
>>      echo "mkfs.btrfs not installed; cannot test btrfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" btrfs
>> diff --git a/exfat_test.in b/exfat_test.in
>> index 7939f25..7acde19 100644
>> --- a/exfat_test.in
>> +++ b/exfat_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.exfat >/dev/null 2>&1; then
>>      echo "mkfs.exfat not installed; cannot test exFAT."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" exfat
>> diff --git a/f2fs_test.in b/f2fs_test.in
>> index 85f8cc8..a020a0f 100644
>> --- a/f2fs_test.in
>> +++ b/f2fs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.f2fs >/dev/null 2>&1; then
>>    echo "mkfs.f2fs not installed; cannot test f2fs."
>> - exit 99
>> + exit 77
>>   fi
>>   
>>   
>> diff --git a/hfs_test.in b/hfs_test.in
>> index 960f1cb..077683c 100644
>> --- a/hfs_test.in
>> +++ b/hfs_test.in
>> @@ -12,12 +12,12 @@ fi
>>   
>>   if ! which mkfs.hfs >/dev/null 2>&1; then
>>      echo "mkfs.hfs not installed; cannot test HFS."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   if ! grep -q mac_roman /proc/modules && ! modprobe mac_roman; then
>>      echo "no mac-roman support; cannot test HFS."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" hfs
>> diff --git a/hfsplus_test.in b/hfsplus_test.in
>> index f727cf0..cb36a36 100644
>> --- a/hfsplus_test.in
>> +++ b/hfsplus_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.hfsplus >/dev/null 2>&1; then
>>      echo "mkfs.hfsplus not installed; cannot test hfsplus."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" hfsplus
>> diff --git a/jfs_test.in b/jfs_test.in
>> index d13780e..86f9ebe 100644
>> --- a/jfs_test.in
>> +++ b/jfs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.jfs >/dev/null 2>&1; then
>>      echo "mkfs.jfs not installed; cannot test JFS."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" jfs
>> diff --git a/nilfs2_test.in b/nilfs2_test.in
>> index 8cc9375..719972f 100644
>> --- a/nilfs2_test.in
>> +++ b/nilfs2_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.nilfs2 >/dev/null 2>&1; then
>>      echo "mkfs.nilfs2 not installed; cannot test nilfs2."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" nilfs2
>> diff --git a/ntfs_test.in b/ntfs_test.in
>> index c2b08d2..da73c59 100644
>> --- a/ntfs_test.in
>> +++ b/ntfs_test.in
>> @@ -12,12 +12,12 @@ fi
>>   
>>   if ! which mkfs.ntfs >/dev/null 2>&1; then
>>      echo "mkfs.ntfs not installed; cannot test ntfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   if ! which setfattr >/dev/null 2>&1; then
>>      echo "setfattr not installed; cannot test ntfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" ntfs
>> diff --git a/reiserfs_test.in b/reiserfs_test.in
>> index 37226c0..36e34c3 100644
>> --- a/reiserfs_test.in
>> +++ b/reiserfs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.reiserfs >/dev/null 2>&1; then
>>      echo "mkfs.reiserfs not installed; cannot test reiserfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" reiserfs
>> diff --git a/romfs_test.in b/romfs_test.in
>> index f968e9b..98bb50c 100644
>> --- a/romfs_test.in
>> +++ b/romfs_test.in
>> @@ -4,7 +4,7 @@ set -e
>>   
>>   if ! which genromfs >/dev/null 2>&1; then
>>      echo "genromfs not installed; cannot test romfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" romfs
>> diff --git a/udf_test.in b/udf_test.in
>> index 302b28a..8968fb1 100644
>> --- a/udf_test.in
>> +++ b/udf_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkudffs >/dev/null 2>&1; then
>>      echo "mkudffs not installed; cannot test UDF."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" udf
>> diff --git a/xfs_test.in b/xfs_test.in
>> index 5e029c1..8a648aa 100644
>> --- a/xfs_test.in
>> +++ b/xfs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which mkfs.xfs >/dev/null 2>&1; then
>>      echo "mkfs.xfs not installed; cannot test xfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   
>> diff --git a/zfs_test.in b/zfs_test.in
>> index 58cc25b..5d0f07d 100644
>> --- a/zfs_test.in
>> +++ b/zfs_test.in
>> @@ -12,7 +12,7 @@ fi
>>   
>>   if ! which zpool >/dev/null 2>&1; then
>>      echo "zpool not installed; cannot test zfs."
>> -   exit 99
>> +   exit 77
>>   fi
>>   
>>   "@builddir@/grub-fs-tester" zfs
--------------4Qn18JHLhWGYlWUMEoyr1u3T
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hi Glenn,<br>
      <br>
    </p>
    <div class="moz-cite-prefix">On 02/02/24 2:59 am, Glenn Washburn
      wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20240201152907.610834bb@crass-HP-ZBook-15-G2">
      <pre class="moz-quote-pre" wrap="">Hi Krishan,

On Tue, 30 Jan 2024 04:18:13 -0600
Krishan Gopal Saraswat <a class="moz-txt-link-rfc2396E" href="mailto:krishang@linux.ibm.com">&lt;krishang@linux.ibm.com&gt;</a> wrote:

</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">Currently many tests ends up in an ERROR state due to the environment not
having relevant tools, majorly being due to different file systems.

For example before this patch the ntfs test fails with the following error:

    mkfs.ntfs not installed; cannot test ntfs.
    ERROR ntfs_test (exit status: 99)

This was caused due to it returning 99 exit status, which represents ERROR.
If a particular tool is not installed/ dependecies not met, it should go to
SKIP state.
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
This is working as intended. An exit code of 99 represents a "hard
error"[1], which is not a normal error and indicates a failure that
results from an improperly run test. This is to distinguish from errors
that we actually care about resulting from properly run tests. A
skipped test, exit code 77, are for tests that should not actually be
run, as in the case of tests that do not apply to the target being
used. This matters because those running tests should be notified that
they are not properly running all the tests (usually due to lack of
dependencies). Skipping those failing tests obscures this fact. The
point of the test suite is to have all the tests run, not to only run
the successful ones and ignore the rest.

What problem does this patch actually solve?
</pre>
    </blockquote>
    <p><span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">Thanks for the review, 
</span></p>
    <p><span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">My view of SKIP/ERROR is the following.
</span></p>
    <span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">Considering the following two conditions for SKIP:
    What ever not supported on a particular platform [powerPC].
For example NTFS file system is for Windows and not supported on Linux - in this case expecting a SKIP instead of ERROR

Considering the following for ERROR:
    Expected tool is available but failed due to some error.

This patch will help in getting the correct output for a test execution that is not supported.

</span>
    <p><span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">Thanks,</span></p>
    <p><span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">Krishan</span></p>
    <p><span
style="color: rgb(209, 210, 211); font-family: Monaco, Menlo, Consolas, &quot;Courier New&quot;, monospace; font-size: 12px; font-style: normal; font-variant-ligatures: none; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgba(232, 232, 232, 0.04); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;"></span></p>
    <blockquote type="cite"
      cite="mid:20240201152907.610834bb@crass-HP-ZBook-15-G2">
      <pre class="moz-quote-pre" wrap="">

Glenn

[1]
<a class="moz-txt-link-freetext" href="https://www.gnu.org/software/automake/manual/html_node/Scripts_002dbased-Testsuites.html">https://www.gnu.org/software/automake/manual/html_node/Scripts_002dbased-Testsuites.html</a>

</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">After this patch, ntfs test skips if the tool is not available, with the
following message:

    mkfs.ntfs not installed; cannot test ntfs.
    SKIP ntfs_test (exit status: 77)

Many such test cases had similar failures and have been modified to SKIP state.

The following test cases also had similar failures and have been modified from
ERROR to SKIP state:
    hfsplus_test, ntfs_test, reiserfs_test, f2fs_test, nilfs2_test, romfs_test, exfat_test, udf_test, hfs_test, jfs_test, btrfs_test, zfs_test, xfs_test

Signed-off-by: Krishan Gopal Saraswat <a class="moz-txt-link-rfc2396E" href="mailto:krishang@linux.ibm.com">&lt;krishang@linux.ibm.com&gt;</a>
---
 btrfs_test.in    | 2 +-
 exfat_test.in    | 2 +-
 f2fs_test.in     | 2 +-
 hfs_test.in      | 4 ++--
 hfsplus_test.in  | 2 +-
 jfs_test.in      | 2 +-
 nilfs2_test.in   | 2 +-
 ntfs_test.in     | 4 ++--
 reiserfs_test.in | 2 +-
 romfs_test.in    | 2 +-
 udf_test.in      | 2 +-
 xfs_test.in      | 2 +-
 zfs_test.in      | 2 +-
 13 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/btrfs_test.in b/btrfs_test.in
index 0d098c9..a07d2e5 100644
--- a/btrfs_test.in
+++ b/btrfs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.btrfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.btrfs not installed; cannot test btrfs."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" btrfs
diff --git a/exfat_test.in b/exfat_test.in
index 7939f25..7acde19 100644
--- a/exfat_test.in
+++ b/exfat_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.exfat &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.exfat not installed; cannot test exFAT."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" exfat
diff --git a/f2fs_test.in b/f2fs_test.in
index 85f8cc8..a020a0f 100644
--- a/f2fs_test.in
+++ b/f2fs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.f2fs &gt;/dev/null 2&gt;&amp;1; then
  echo "mkfs.f2fs not installed; cannot test f2fs."
- exit 99
+ exit 77
 fi
 
 
diff --git a/hfs_test.in b/hfs_test.in
index 960f1cb..077683c 100644
--- a/hfs_test.in
+++ b/hfs_test.in
@@ -12,12 +12,12 @@ fi
 
 if ! which mkfs.hfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.hfs not installed; cannot test HFS."
-   exit 99
+   exit 77
 fi
 
 if ! grep -q mac_roman /proc/modules &amp;&amp; ! modprobe mac_roman; then
    echo "no mac-roman support; cannot test HFS."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" hfs
diff --git a/hfsplus_test.in b/hfsplus_test.in
index f727cf0..cb36a36 100644
--- a/hfsplus_test.in
+++ b/hfsplus_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.hfsplus &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.hfsplus not installed; cannot test hfsplus."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" hfsplus
diff --git a/jfs_test.in b/jfs_test.in
index d13780e..86f9ebe 100644
--- a/jfs_test.in
+++ b/jfs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.jfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.jfs not installed; cannot test JFS."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" jfs
diff --git a/nilfs2_test.in b/nilfs2_test.in
index 8cc9375..719972f 100644
--- a/nilfs2_test.in
+++ b/nilfs2_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.nilfs2 &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.nilfs2 not installed; cannot test nilfs2."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" nilfs2
diff --git a/ntfs_test.in b/ntfs_test.in
index c2b08d2..da73c59 100644
--- a/ntfs_test.in
+++ b/ntfs_test.in
@@ -12,12 +12,12 @@ fi
 
 if ! which mkfs.ntfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.ntfs not installed; cannot test ntfs."
-   exit 99
+   exit 77
 fi
 
 if ! which setfattr &gt;/dev/null 2&gt;&amp;1; then
    echo "setfattr not installed; cannot test ntfs."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" ntfs
diff --git a/reiserfs_test.in b/reiserfs_test.in
index 37226c0..36e34c3 100644
--- a/reiserfs_test.in
+++ b/reiserfs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.reiserfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.reiserfs not installed; cannot test reiserfs."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" reiserfs
diff --git a/romfs_test.in b/romfs_test.in
index f968e9b..98bb50c 100644
--- a/romfs_test.in
+++ b/romfs_test.in
@@ -4,7 +4,7 @@ set -e
 
 if ! which genromfs &gt;/dev/null 2&gt;&amp;1; then
    echo "genromfs not installed; cannot test romfs."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" romfs
diff --git a/udf_test.in b/udf_test.in
index 302b28a..8968fb1 100644
--- a/udf_test.in
+++ b/udf_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkudffs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkudffs not installed; cannot test UDF."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" udf
diff --git a/xfs_test.in b/xfs_test.in
index 5e029c1..8a648aa 100644
--- a/xfs_test.in
+++ b/xfs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which mkfs.xfs &gt;/dev/null 2&gt;&amp;1; then
    echo "mkfs.xfs not installed; cannot test xfs."
-   exit 99
+   exit 77
 fi
 
 
diff --git a/zfs_test.in b/zfs_test.in
index 58cc25b..5d0f07d 100644
--- a/zfs_test.in
+++ b/zfs_test.in
@@ -12,7 +12,7 @@ fi
 
 if ! which zpool &gt;/dev/null 2&gt;&amp;1; then
    echo "zpool not installed; cannot test zfs."
-   exit 99
+   exit 77
 fi
 
 "@builddir@/grub-fs-tester" zfs
</pre>
      </blockquote>
    </blockquote>
  </body>
</html>

--------------4Qn18JHLhWGYlWUMEoyr1u3T--



--===============6586967929104941115==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6586967929104941115==--


