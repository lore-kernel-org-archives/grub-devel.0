Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOwhU-000421-W2
	for mharc-grub-devel@gnu.org; Mon, 30 Apr 2012 15:56:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOwhR-00041p-PX
	for grub-devel@gnu.org; Mon, 30 Apr 2012 15:55:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOwhQ-000437-0w
	for grub-devel@gnu.org; Mon, 30 Apr 2012 15:55:57 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:32906)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOwhP-00042r-Qk
	for grub-devel@gnu.org; Mon, 30 Apr 2012 15:55:55 -0400
Received: by qcsd16 with SMTP id d16so1883842qcs.0
	for <grub-devel@gnu.org>; Mon, 30 Apr 2012 12:55:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=U8baJybFufB4VVwjrTZ3CtyjLUFNjGJxlL7fzdu6ljA=;
	b=P/LbsN3D9BaasLF6jv3+kpVW0VWmUveJ1dMqi5MFHKam4PT8fMY9wkUGn5BAqw4l/o
	VPmysnd4KNJhIzXtJH2CenEZ6SYq2iQk22vxnYOZ8pAtOs4EKW/xibjJCfPLOpulymiv
	ESyZ8pECysqrusn8sFOI8ct+Yg2sQ8ys2plhobpGI3U6VXjZ29Nl+3cFW+zpvAOQTGZ8
	aU9VPgDk5frTthAmivjQlLMNIZv1AH++TVyNL4GeDgmjfwWUEDyDyUgs4XtADfCoAw+j
	h0I3BEhGXn2m9hZSzVbqnKMPFbm+xUADRpoKaVcVCMBzJ7Mw6eZh2Ai9GeLATy20RFbn
	GozQ==
MIME-Version: 1.0
Received: by 10.229.111.66 with SMTP id r2mr5764719qcp.140.1335815753991; Mon,
	30 Apr 2012 12:55:53 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Mon, 30 Apr 2012 12:55:53 -0700 (PDT)
In-Reply-To: <4F9ECACF.6050803@gmail.com>
References: <CAF-6-Q1UrG4Vn_CfvAG7U2wH1Tby1VCM992AbxsntUCz78ME2w@mail.gmail.com>
	<4F9ECACF.6050803@gmail.com>
Date: Tue, 1 May 2012 03:55:53 +0800
Message-ID: <CAF-6-Q0Cxw1BtXwNrP5KGNojo+ZkMHQKmDxJGrR_UpSOaPq9SQ@mail.gmail.com>
Subject: Re: RFC: enhanced memory protection support
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 Apr 2012 19:55:59 -0000

On Tue, May 1, 2012 at 1:24 AM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 30.04.2012 17:26, Bean wrote:
>> Hi,
>>
>> While testing network function in efi mode, I've found several memory
>> leak related to fragmentation, but there is still some memory problem
>> that's very tricky to locate. For example, you can run testspeed on a
>> large file several times in a row and it could show the memory error.
>> Since network condition are very difficult to reproduce, I have to
>> look at the source of this issue, memory allocation. Currently it has
>> mm_debug option that could print out file and line number of each
>> memory call, but it's quite useless since we can't find the relevant
>> informaton with full screen of prints.
>> Here are some of my ideas for enhanced memory protection support:
>>
>> 1, when we allocate memory, we append some information at the end of
>> the buffer, which include filename, lineno of caller, and tag to
>> indicate what is used for and some padding to detect memory overwrite
>> problem.
>>
>> 2. add a command to print the current memory list with extended
>> information, this can be used to find memory leaks.
>>
>> 3. it's also a good idea to run the memory check in automated test to
>> locate potential issue.
> This is pretty easy to do leveraging some of the code I did for POSIX
> support. But:
> - Due to additional time and space required it should be done only when
> mm-debug is enabled.
> - The additional data has to be stored before rather than after the
> range since we store all the info before.
> - Integrating with automated tests isn't that easy since some memory is
> intentionally never freed i.a. disk cache or otherwise in use (i.a.
> terminal). We need exceptions for those.
> I have half-working patch, just needs few fixes.

Hi,

Some thoughts about this:

We can assign a sequence id for each allocated memory, then we can
search memory allocated from point A to B. This can be used to skip
memory allocated during initialization stage.

We can use special tag for memory that would stick around, for
example, the *prefix: *cache, *fs, *term, etc, then we can skip them
in auto tests.

--=20
Best wishes
Bean

