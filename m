Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOSCf-00010o-Hi
	for mharc-grub-devel@gnu.org; Wed, 08 Jul 2009 04:08:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOSCc-0000yk-4t
	for grub-devel@gnu.org; Wed, 08 Jul 2009 04:08:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOSCV-0000vk-G0
	for grub-devel@gnu.org; Wed, 08 Jul 2009 04:08:28 -0400
Received: from [199.232.76.173] (port=51937 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOSCV-0000vZ-4B
	for grub-devel@gnu.org; Wed, 08 Jul 2009 04:08:23 -0400
Received: from mail-yx0-f185.google.com ([209.85.210.185]:44097)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <yannick.battail@gmail.com>) id 1MOSCU-0005St-Jw
	for grub-devel@gnu.org; Wed, 08 Jul 2009 04:08:22 -0400
Received: by yxe15 with SMTP id 15so2989366yxe.14
	for <grub-devel@gnu.org>; Wed, 08 Jul 2009 01:08:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fXHuxn8u6KMQNOCTaxH1ijmDT3r7MuANuRDS2yGQ+T4=;
	b=v6vXqSlEg7QzB5MddvumF8ZvzEkolfT7z8xr3WrwfQtQP+tXq9V3oCJs6m43PM6LXH
	kzMmx/zeVbPeYrwJVrdScjDssTJHLTvR5Cy48Ufuz+vJsdSSg3tu6hq7WB+95PiBc6Sd
	KDoNDqfffnNMZLcPQvgF/E9uCewO1a4PGRdTQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Gm2qAA+eJyAE/aCgtvIzS/nUOS9Cldv0zLT652m9j9TNzL6EQxzHP2o/x7vXHnrBnZ
	+L2gBOuUK0TVyQWGXGZr5gkBcSKEXDHBK7UTnVgskoQ/nNT4PEKHFgxya01CAQTXl8qp
	SU+XnHbMekgN4aKX+l7d5+IbcTA+2yE8wL8WM=
MIME-Version: 1.0
Received: by 10.151.38.13 with SMTP id q13mr1439358ybj.76.1247040501428; Wed, 
	08 Jul 2009 01:08:21 -0700 (PDT)
In-Reply-To: <4a544228.14098e0a.08c3.ffffb5eaSMTPIN_ADDED@mx.google.com>
References: <4a544228.14098e0a.08c3.ffffb5eaSMTPIN_ADDED@mx.google.com>
Date: Wed, 8 Jul 2009 10:08:21 +0200
Message-ID: <275d99b10907080108y58d9c8d2ldb9c3eb464853fc@mail.gmail.com>
From: Battail Yannick <yannick.battail@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 65, Issue 17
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
X-List-Received-Date: Wed, 08 Jul 2009 08:08:31 -0000

>> > With LUA, we can have a more user friendly interface. I like way rEFIt
>> > works, it doesn't require configuration. At runtime, it detects os and
>> > shows an icon for each of them. We can achieve similar goal using lua.
>> > Of course, advanced user can write the menu manually, but for most
>> > user, a smart auto-generated menu may be more appealing.
>>
>> But we have grub-mkconfig for that.  This is what distributions shipping
>> GRUB are using.
>
> That's what distributions shipping GRUB2 are using.  Fedora is totally
> unaware of grub-mkconfig, so I have to rerun it every time I install a
> new kernel.
>
> grub-mkconfig won't pick up all filesystems, mounted and unmounted.
> Processing unmounted filesystem would require a binary with GRUB
> filesystem code linked into it, perhaps grub-fstest or a separate
> binary.
>
> And let's not forget about recovery disks.  That's where lua would
> really shine.
>

os-detecte is a good idea:
I have an external hard drive with an ubuntu on it.
When I plug it, thanks to os-detect, I dont have to boot the OS in my
internal drive
and run grub-mkconfig
I just choose the good line in the menu


