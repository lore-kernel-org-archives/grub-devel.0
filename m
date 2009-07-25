Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUndS-0001Hx-O8
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 16:14:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUndP-0001CM-Ot
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:14:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUndL-00014E-64
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:14:23 -0400
Received: from [199.232.76.173] (port=44706 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUndL-00014B-0F
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:14:19 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:34742)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUndK-0005VM-Nk
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:14:18 -0400
Received: by bwz17 with SMTP id 17so1088753bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 13:14:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Mq6ZfqXTFiDBNe+yfbM3XYgFJItlzgw5qmusjEV3WTk=;
	b=GGdcOxqfcKxU66sculIs+G6QbDhL29DL+pC01NQ7SLCN1opNk1/5LGarCt/Z6kuQBy
	bVEt/DhgcZg2V9k40oYk0fzqZvd8MU34T+f6e7/MRp3uWedk7ABFDzOjiWBUzPolpSnU
	b3fsW+/fpq/FqfZXIV5ZCg3PxQWjGy/BYrV0M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=o2X1O3uFRy60agmN2k7f79TjU5sqT1/0+QAgAM0p+7Lh1IIYiLWfOuOto8Js8vJbfx
	WOAx41JksTJ5yOorOtSaACu2DeTpEgCXaPixVr2eg6VBev6EFdVFXHHFiaNId6gMWHxj
	LC468KZfvuGuAjfSmhb9WCEWwLkF1lc3YzVWQ=
MIME-Version: 1.0
Received: by 10.204.54.4 with SMTP id o4mr1192085bkg.208.1248552856272; Sat, 
	25 Jul 2009 13:14:16 -0700 (PDT)
In-Reply-To: <a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
	<a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
Date: Sat, 25 Jul 2009 22:14:16 +0200
Message-ID: <d7ead6de0907251314o6044adafj99a886c18b07d5d7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Sat, 25 Jul 2009 20:14:24 -0000

>
>
> No, I mean that the arrow keys work normally but the menu is drawn
> rotated to match the screen orientation.
This would require
(a) video support for EFI. This is simple to implement once
framebuffer split is in
(b) rotation support in gfxterm. Patches are welcome
>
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


