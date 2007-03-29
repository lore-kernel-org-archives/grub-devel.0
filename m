Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWoLC-0006cz-7H
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2007 02:42:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWoL9-0006cW-NH
	for grub-devel@gnu.org; Thu, 29 Mar 2007 02:42:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWoL7-0006bN-D3
	for grub-devel@gnu.org; Thu, 29 Mar 2007 02:42:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWoL7-0006bC-A2
	for grub-devel@gnu.org; Thu, 29 Mar 2007 01:42:29 -0500
Received: from nf-out-0910.google.com ([64.233.182.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ersaloz@gmail.com>) id 1HWoIX-0002T6-Rq
	for grub-devel@gnu.org; Thu, 29 Mar 2007 02:39:50 -0400
Received: by nf-out-0910.google.com with SMTP id n15so90022nfc
	for <grub-devel@gnu.org>; Wed, 28 Mar 2007 23:39:39 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:from:to:cc:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:importance:in-reply-to:x-mimeole;
	b=obHOiS+4pJVlBqthN2hd/hJrqCAJa360Bz0clKiPYfNqoyFqE0flSvDb0EhQy2QtIWVQZxaQm1Fi00DNxgFTPSN9NEg8F0uXpKJA/4dWhZnjjJVp8RipepwcpJcUSfplwsHMbE6yOj3NoxMgP1qAz/lR7Pxl5DwEuDMEgPqWoqg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:from:to:cc:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:importance:in-reply-to:x-mimeole;
	b=kuFtFVGKd9Wl3qYgJDfeyMv3ZH8f+8JVB0c8SLJPorCwlLuaSQqRHXIwCaTm6Ttp7sbnpgXEa1hlYXtbthX3iZXPupLk/aqp+gsXYiih43xcAdZxZ5idTobBHiWpLUglm0mlya8HT5EsY4BSLGwXP3o2eZC3MJdtnB8x+qp5+L0=
Received: by 10.78.149.13 with SMTP id w13mr81729hud.1175150379732;
	Wed, 28 Mar 2007 23:39:39 -0700 (PDT)
Received: from asinusaureus ( [81.34.81.8])
	by mx.google.com with ESMTP id q27sm813681nfc.2007.03.28.23.39.37;
	Wed, 28 Mar 2007 23:39:38 -0700 (PDT)
From: "Ernest Sales" <ersaloz@gmail.com>
To: "'Hitoshi Ozeki'" <h-ozeki@ck2.so-net.ne.jp>
Date: Thu, 29 Mar 2007 08:39:36 +0200
Message-ID: <000001c771cd$062cc460$2101a8c0@asinusaureus>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6626
Importance: Normal
In-Reply-To: <460a9fb4.7dc3c2f3.286c.ffffde40SMTPIN_ADDED@mx.google.com>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Cc: grub-devel@gnu.org
Subject: Re: I write a patch for Japanese NEC i386 old computers.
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
X-List-Received-Date: Thu, 29 Mar 2007 06:42:32 -0000

On Thu, 29 Mar 2007 00:27:06 +0900 "Hitoshi Ozeki"
<h-ozeki@ck2.so-net.ne.jp> wrote:

> 1. name of architecture.
>
> In Japan, The 'PC-98' means the NEC PC-9800 series and its compatible
machines.
> But, In the other country, 'PC98' means a hardware standard set by
Microsoft and
> a consortium of hardware manufacturers.
> I afraid to mistake, so named as 'NEC98'. But, I do not have a intent to
> persist this name.

I am unaware of the subtleties of architectures, but here is more specific
info of what is called "pc98" by the *BSD people, so you can make up your
mind:

FreeBSD:
http://www.freebsd.org/relnotes/6-STABLE/hardware/pc98/support-sys.html
NetBSD: http://netbsd.org/Ports/
NetBSD: http://www.nisoc.or.jp/~karl/netbsd-pc98/ (in japanese)

Regarding the Linux distros I didn't do my homework yet.

Cheers,
Ernest Sales




