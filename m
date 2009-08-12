Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbCxB-0007DC-Dq
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 08:29:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbCx9-0007AY-Oz
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:29:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbCx4-00074v-FP
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:29:14 -0400
Received: from [199.232.76.173] (port=46242 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbCx4-00074p-8v
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:29:10 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:45649)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbCx3-00049K-Pr
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:29:10 -0400
Received: by fxm1 with SMTP id 1so3481491fxm.31
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 05:29:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=gChvMV8zvPNRxCYw4rtVi0Z4D/VJ/uC802Ge1Aj8lFU=;
	b=RR7o8hgd0mT5ETt06mLtAJKZ5nsGHAFfobSQaf+ayDeLoZJsupvpc+FCRxj3tbPrXA
	DtzKvgJPbN47FWFEanurWpmbRhV2rN4HlFkTrqjoxhFJyCGA/VZ6SxTK8MjJDDuD9zsw
	Op01ObY2XGNxdM/WWRLAiyY0fonhREbSSlt5g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=gMsYVTlFbBxEgcS/KU1TDu/1e6/UJs3N+NYof5Tb8SFEMGM5QNsmTcz80ANLbvIzC2
	jiBFY1a16rkXB4RQkZp7yPj78U4kT5yFJNKiT4ac60vGdY6hd9Oc9217Ek0+3CToctvE
	8h2GtOmcW3s1HPME8LiTNeFNgpBYQ+ygYlv/o=
MIME-Version: 1.0
Received: by 10.204.24.71 with SMTP id u7mr45031bkb.35.1250080143837; Wed, 12 
	Aug 2009 05:29:03 -0700 (PDT)
Date: Wed, 12 Aug 2009 14:29:03 +0200
Message-ID: <d7ead6de0908120529u337fe279m419b3858b8718ef0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Video on EFI (was Re: RFC: 1.97 roadmap)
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
X-List-Received-Date: Wed, 12 Aug 2009 12:29:16 -0000

> With GOP we get access to the framebuffer which is about as good or bad as VBE.
GOP is supported only on UEFI 2.0, not EFI 1.10
>
> UGA is a different story. It only supports Blt (and FillRect), not
> direct access, and the the Blt data probably has to be the same format
> as the screen data.
>
> This could be supported by creating an offscreen bitmap to which
> video_fb would draw and which would be (partially) transferred using
> the UGA Blt after every change. This would, however require some
> callback which says what part was affected to be efficient.
It can be implemented together with double buffering. the same as
Collin's "blit double buffering" works now.
>
> Accelerated drivers might be also somewhat picky about the pixel
> format (BGR vs RGB, 16bit vs 15bit) but these would typically have the
> framebuffer mapped somewhere and could use video_fb for formats they
> do not accelerate.
>
Accelerated drivers are another story and they'll have a full control
of gfx unlike using firmware functions
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


