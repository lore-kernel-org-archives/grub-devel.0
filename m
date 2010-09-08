Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtG9A-0006p9-Nw
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 04:36:48 -0400
Received: from [140.186.70.92] (port=34962 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtG94-0006ow-7m
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:36:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtG8y-00032q-IB
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:36:42 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:34999)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtG8y-00032j-Ag
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:36:36 -0400
Received: by iwn33 with SMTP id 33so9003210iwn.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 01:36:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=06gy3zdF1a3u3Yq/ltAtF7xBRIzc9e5A9ARjyia7ZkU=;
	b=GhpMBtaZSxi7+BjD6EXaxbZGBWwLmkU+Mfg4ixv6p8Ye/BFq6E7KdZ0NpwysqHOjlk
	SEawJOeB2s5a7uLUMjlJ6GgQxaQPMthChbWAe5Ka1HcmWtKwN8ccl7lPETBdzuR4HNCZ
	Qm7JAdwz7rljMMzgT/5cnclScqn16ivjOpnnc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=YE2qeC8KR3ucpiERY3vl4oOJYAGUgICMG/PtFTXpMUD2Gmryp9r5wsrlVSbbMwkzI5
	R0eQxyIZ4l+dfiUxqh8cNvUy0zqRKpuBgxYZmne0S2W3F9eRoKva1G8ZWzE6V/RC32Ms
	hp65xHHgSjX3GS8dvLbany3RZyZQxATo8VdCs=
MIME-Version: 1.0
Received: by 10.231.11.72 with SMTP id s8mr9363462ibs.110.1283934995429; Wed,
	08 Sep 2010 01:36:35 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.181.86 with HTTP; Wed, 8 Sep 2010 01:36:35 -0700 (PDT)
In-Reply-To: <20100907234220.54cf8040@gmail.com>
References: <20100907234220.54cf8040@gmail.com>
Date: Wed, 8 Sep 2010 10:36:35 +0200
X-Google-Sender-Auth: D9PBz3GudS_7Fl2FA1jZv0wmTkI
Message-ID: <AANLkTikm-UK0hY6EwFbqqc254P4vZgQTLKzch1inJegB@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Sep 2010 08:36:47 -0000

2010/9/8, Teresa e Junior <teresaejunior@gmail.com>:
> But due to some features I need (not the eyecandy), I noticed the CD
> only boots without gfx support (which is the most important for me).

You need to write a grub.cfg for that.  Check this one as an example
and adjust to your liking:

http://svn.debian.org/viewsvn/d-i/trunk/installer/build/boot/kfreebsd/grub-kfreebsd-cdrom.cfg?revision=64460&view=markup

-- 
Robert Millan

