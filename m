Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh6wz-0008KL-FR
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 15:17:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh6wx-0008If-CV
	for grub-devel@gnu.org; Fri, 28 Aug 2009 15:17:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh6ws-0008DY-FK
	for grub-devel@gnu.org; Fri, 28 Aug 2009 15:17:26 -0400
Received: from [199.232.76.173] (port=55956 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh6ws-0008DI-5y
	for grub-devel@gnu.org; Fri, 28 Aug 2009 15:17:22 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53190)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh6wr-0001mr-Oa
	for grub-devel@gnu.org; Fri, 28 Aug 2009 15:17:22 -0400
Received: by fxm26 with SMTP id 26so2128743fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 12:17:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=XaYztDDgzOUsIyztYyZHxR6ndiZVfr0HGcrJsgKlGew=;
	b=s4iYRWScysa2DEjB/LudDZz1KoHwtMvl6HS4iJhCDj5qahJCmJU3zP+61IUVMaYQOw
	DTFXo8M9TGBXMdoT9H/wL/Z7Yb2il63KgzYxHULx2EQrXcHQ4DJVcLvYOuT+m953rYjs
	+QRcR+QOwBV0ncZkaMTI8YVEdv2Jz/QbtIcO4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=XgpvUxkfx7ttH4Jri0co9PUnn5Pa6nRHJeTuQ954lBUApvH7ABJfeT3HG6NSQXMSrH
	SnhvfxbXxymY37qs47KZVwftpgAM6aSTBNzqpKfQCQ5y0jekWG/588bCWFT4zQyPvPBf
	/e9Q+z5bWac3rgrOIieAiIrd5x4+SmGMTCvUc=
MIME-Version: 1.0
Received: by 10.204.24.130 with SMTP id v2mr1237418bkb.33.1251487040819; Fri, 
	28 Aug 2009 12:17:20 -0700 (PDT)
In-Reply-To: <d7ead6de0908281216j1dd6feb6qb46faa463126a848@mail.gmail.com>
References: <d7ead6de0908281216j1dd6feb6qb46faa463126a848@mail.gmail.com>
Date: Fri, 28 Aug 2009 21:17:20 +0200
Message-ID: <d7ead6de0908281217j33af28c0ga21703a2e11b828d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Inline utf16_to_utf8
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
X-List-Received-Date: Fri, 28 Aug 2009 19:17:27 -0000

 2009-08-28  Vladimir Serbinenko  <phcoder@gmail.com>

       * kern/misc.c (grub_utf16_to_utf8): Move from here ...
       * include/grub/charset.h (grub_utf16_to_utf8): ... to here. Inlined.
       All users updated.
       * include/grub/misc.h (grub_utf16_to_utf8): Removed.

On Fri, Aug 28, 2009 at 9:16 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Needs my usb patch first. Size of cores with filesystems needing
> UTF-16 doesn't change much (difficult to say if it increases or
> decreases ecause compression performance varies with other modules
> (bisdisk vs ata, ...) and even with module order) and decreases th
> size of core by about 150 bytes if UTF-16 isn't needed
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


