Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1enmBK-0005nV-BI
	for mharc-grub-devel@gnu.org; Mon, 19 Feb 2018 09:12:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pushbx@38.de>) id 1enmBH-0005mw-P8
	for grub-devel@gnu.org; Mon, 19 Feb 2018 09:12:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pushbx@38.de>) id 1enmBC-0003Fn-Nf
	for grub-devel@gnu.org; Mon, 19 Feb 2018 09:12:35 -0500
Received: from mail.38.de ([81.209.249.38]:42981)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pushbx@38.de>) id 1enmBC-0003FA-BX
	for grub-devel@gnu.org; Mon, 19 Feb 2018 09:12:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=38.de;
	s=mail; 
	h=Content-Transfer-Encoding:Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:References:Cc:To:Subject:From;
	bh=8lyiIvH7wP/xIU2oX1E7/ZLZVlP8RDxRkiwstz8u8qY=; 
	b=CBafTq4bFDFzLkgStf9tKUJNAlwHni4rbAiMIFcDmO5YZg2L0PniplKblfcmzkwozvnlXfwMpHuwbGuTMlBxmGH4qhW9vZShT9uiFyCuQMQwXDmgQJHL5LchyhLQ9a/qXdAdkcc+dV1YhIirkUr9kRAakd21YQK0BU+tW5n/3jU=;
Received: from x59cc9b82.dyn.telefonica.de ([89.204.155.130]
	helo=[192.168.1.3])
	by mail.38.de with esmtpsa (TLSv1:DHE-RSA-AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <pushbx@38.de>)
	id 1enmB9-00048M-Ae; Mon, 19 Feb 2018 15:12:27 +0100
From: "C. Masloch" <pushbx@38.de>
Subject: Re: [PATCH] chainloader: Fix wrong break condition (must be AND not
	OR)
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <1b69cd91-2263-e834-dbba-0af3de3ff0be@38.de>
	<20180129170940.GE30244@router-fw-old.local.net-space.pl>
	<8fb6091e-6525-2eed-5b13-165ef93d4176@38.de>
	<20180206154106.GB15664@router-fw-old.local.net-space.pl>
Message-ID: <5e8b63e7-64da-07ab-f390-b4c85fdb6cd6@38.de>
Date: Mon, 19 Feb 2018 15:12:26 +0100
MIME-Version: 1.0
In-Reply-To: <20180206154106.GB15664@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x [fuzzy]
X-Received-From: 81.209.249.38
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
X-List-Received-Date: Mon, 19 Feb 2018 14:12:37 -0000

On at 2018-02-06 16:41 +01:00, Daniel Kiper wrote:
>>> I am happy that you fix that issue but
>>>   https://en.wikipedia.org/wiki/Design_of_the_FAT_file_system#BPB331_OFS_15h
>>> shows that life is more complicated.
>>>
>>> Could you take that into account?
>>
>> MS-DOS 3.20 and 3.30 BPBs aren't supported anyway. The special case for
> 
> Aren't supported by whom? GRUB2?

Yes. If you look at include/grub/fat.h, the format is that which is
specified as "DOS 3.31" BPB by the Wikipedia article (plus FAT32 EBPB).
(Note that some of the offsets in the comments of struct grub_fat_bpb
are wrong. I'll change these in the patch v2.)

>> using a partition table entry's partition length field isn't applicable
>> here. (If it were, the function simply shouldn't check these fields.)
> 
> Please say why exactly it is not applicable here.

Because we are using these fields. If it was to be made applicable, it
should just not check the fields.

>> And this is the first I've read of that DR-DOS extension. (And again,
>> the simple solution to that one is also not to check the fields for zeros.)
>>
>>>> Tested with lDebug booted in qemu via grub2's
>>>> FreeDOS direct loading support, refer to
>>>> https://bitbucket.org/ecm/ldosboot + https://bitbucket.org/ecm/ldebug
>>>
>>> Could you put your SOB here?
>>
>> Like this?
>>
>> Signed-off-by: C. Masloch <pushbx@38.de>
> 
> Yep.
> 
>> (Should I submit a PATCH v2 for this?)
> 
> Yes, please. I am happy to commit this patch if you provide
> such a nice and detailed explanation like above but with better
> formating. And please add some stuff which I asked for too.

Am about to mail the patch v2. (I found out how to make Thunderbird not
wrap long lines! mail.wrap_long_lines = false and mailnews.wraplength = 0.)

Regards,
ecm

