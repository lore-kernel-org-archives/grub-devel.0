Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSq3w-0007pd-BT
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 05:21:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSq3t-0007lZ-GZ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 05:21:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSq3n-0007dE-Nd
	for grub-devel@gnu.org; Tue, 12 Aug 2008 05:21:03 -0400
Received: from [199.232.76.173] (port=40652 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSq3n-0007cc-4j
	for grub-devel@gnu.org; Tue, 12 Aug 2008 05:20:59 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:10144)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSq3l-0003aW-QT
	for grub-devel@gnu.org; Tue, 12 Aug 2008 05:20:58 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1197201tia.10
	for <grub-devel@gnu.org>; Tue, 12 Aug 2008 02:20:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=94XPmxYaPHxpU3cZSJTj5KiP7qFOnmCfSubwm7gu/Pw=;
	b=kycgzoE2G1oDkAf5FrvSGdaD5TfN+DS+1tgnUyVBBieY3Fjc7Y8nuKeLoXZfp2DSrV
	D1w9HhHeuHaMFhpy0OnXMaPTWH71Ot3PcnNIV99w5rZ033DP2YPshgU5vJ7DG/+F0uzR
	MCjuKl5irArioPs2iiVTscaH+f+8pKvXMu5xw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=bja4R0vaNEAknGIknKpYE6j+34jhEElIpdJqQn9MOhrTb5LpeeOg8pkHtti4o/Mu5V
	GhDgcS6M3BOn1p64gs7h7gLpkHgGPrv6MG2JIg2XT2Z0NdLWN4+xgX0taNfxQ1o+dtmI
	p0f+/4x4qoJLwZhDbAoC0dqk1/cvaB6U5sHPA=
Received: by 10.110.70.5 with SMTP id s5mr10862053tia.27.1218532854175;
	Tue, 12 Aug 2008 02:20:54 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 12 Aug 2008 02:20:54 -0700 (PDT)
Message-ID: <ca0f59980808120220n32b6ae7bj20ba0329b89980e4@mail.gmail.com>
Date: Tue, 12 Aug 2008 17:20:54 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080812085731.GB381@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808111838n49af5008p42dd044d0e8b18c9@mail.gmail.com>
	<20080812085731.GB381@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: Use extended blocklist format to support installing to
	raid device.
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
X-List-Received-Date: Tue, 12 Aug 2008 09:21:06 -0000

On Tue, Aug 12, 2008 at 4:57 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Aug 12, 2008 at 09:38:52AM +0800, Bean wrote:
>> Hi,
>>
>> Currently, the blocklist format can only support traditional disk. I'm
>> thinking about a new format that can be used in raid as well.
>>
>> The new format is like this:
>>
>> checksum_0 blocklist_0 checksum_1 blocklist_1 ...
>>
>> The checksum is the checksum of sectors in the blocklist that follows.
>> For example:
>>
>> c1 10+20,40+10 c2 10+50
>>
>> This means 10-30,40-50 sectors from one disk, then 10-60 sectors from
>> another disk. The checksum is used to find the correct disk.
>>
>> For traditional disk, we can also use this format, for example:
>>
>> c1 10+20,40+10
>>
>> This can support install to different disk than the one core.img is
>> in, as it will scan all disks for the correct checksum at runtime.
>
> IMHO, I think we should try to get rid of blocklists, or avoid reliing on
> them as much as possible.  Specially now that we have a good compression
> ratio for msdos partmaps, and plenty of space on gpt ones.

Hi,

Right, but we can't get rid of it totally. For example, if they don't
reserve enough space at the beginning of disk, there is no way to
install grub2 without blocklist. And, some people may want to install
to partition instead of mbr. blocklist is useful in small media as
well, like floppy, which don't the luxury of mbr.

-- 
Bean


