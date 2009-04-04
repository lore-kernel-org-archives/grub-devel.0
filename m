Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lq0vF-0003V1-Ds
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2009 04:08:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lq0vC-0003UC-3t
	for grub-devel@gnu.org; Sat, 04 Apr 2009 04:08:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lq0v7-0003TT-3L
	for grub-devel@gnu.org; Sat, 04 Apr 2009 04:08:09 -0400
Received: from [199.232.76.173] (port=56005 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lq0v6-0003TO-TG
	for grub-devel@gnu.org; Sat, 04 Apr 2009 04:08:04 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:34744)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lq0v6-0003Wz-AO
	for grub-devel@gnu.org; Sat, 04 Apr 2009 04:08:04 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1177828tia.10
	for <grub-devel@gnu.org>; Sat, 04 Apr 2009 01:08:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GVjkB+2P6E65uiQUFesV1cw9dcPzh4bi001VE6gylao=;
	b=lpC7ef6oT21RXkWZKV7bPVFZHQQ85cTxxpY7J25PUXwX1Y6Rg7kj8IGxnAsKk3BAw4
	2auSb51JC9kK9IQWXtIxVN191QP7Cv0mE9t1Tf0B8+SPrs+pm3XiGLpqdGcijflvmfF7
	Z6i2l3uVcJ0TYGGNiua84ejoixvlXEFQNIWho=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ku35+/4rF1wjl+j6PNihkja+5VBM84U8oJtblVcCN8gM4uxiSTOEe4HXtjaj5bJSro
	TitZx6ztbsdAQBqcmqKrDwSH81L4cKxqJ9tn6xHYvh/GM19N70413G8PX1tOiQB8C4Zt
	fWjq7B7J4KkjqQXpMMrnxcByVegK6Y4Jt1S+Y=
MIME-Version: 1.0
Received: by 10.110.95.3 with SMTP id s3mr3075006tib.18.1238832482073; Sat, 04 
	Apr 2009 01:08:02 -0700 (PDT)
In-Reply-To: <ca0f59980903260921n37e73a65g56a0f2f32d7cc265@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
	<48f46e890903240716x4aec7666i6c256865934dee6e@mail.gmail.com>
	<ca0f59980903250842h658bde1ei15ae90de2c18193c@mail.gmail.com>
	<ca0f59980903252356h38e34110tfb67603ee42a69bf@mail.gmail.com>
	<acc911d90903260909v32628808q2ca057e520050d3@mail.gmail.com>
	<ca0f59980903260921n37e73a65g56a0f2f32d7cc265@mail.gmail.com>
Date: Sat, 4 Apr 2009 16:08:02 +0800
Message-ID: <ca0f59980904040108m19672aa2w858eec954ad7c8ac@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Apr 2009 08:08:11 -0000

On Fri, Mar 27, 2009 at 12:21 AM, Bean <bean123ch@gmail.com> wrote:
> On Fri, Mar 27, 2009 at 12:09 AM, step21 <flo@terrorpop.de> wrote:
>> hi,
>> why did you scrap ivt.bin loading ... seems much more complicated now.
>> I'm not sure if I remeber right, but I think ivt.bin worked best for me ...
>
> Hi,
>
> The latest patch support loading file again, but only int10.bin, not
> the whole ivt. In fact, I add a shell script grub-dumpbios that does
> the job:
>
> sudo grub-dumpbios -o /boot/
>
> It would then save vbios.bin and int10.bin to /boot/ directory, in grub2:
>
> loadbios /boot/vbios.bin /boot/int10.bin

Committed.

-- 
Bean


