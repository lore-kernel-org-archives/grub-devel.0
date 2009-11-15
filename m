Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9j1J-0008CD-Q5
	for mharc-grub-devel@gnu.org; Sun, 15 Nov 2009 12:36:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9j1H-0008Bb-Ku
	for grub-devel@gnu.org; Sun, 15 Nov 2009 12:36:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9j1D-0008B1-1H
	for grub-devel@gnu.org; Sun, 15 Nov 2009 12:36:11 -0500
Received: from [199.232.76.173] (port=40576 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9j1C-0008Ay-Rw
	for grub-devel@gnu.org; Sun, 15 Nov 2009 12:36:06 -0500
Received: from mail-iw0-f174.google.com ([209.85.223.174]:58258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N9j1C-0005mp-Hz
	for grub-devel@gnu.org; Sun, 15 Nov 2009 12:36:06 -0500
Received: by iwn4 with SMTP id 4so3498146iwn.14
	for <grub-devel@gnu.org>; Sun, 15 Nov 2009 09:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=nUa0BQ0szwaNgrTnNkgOkBuZ5A/TdncTBf9YM7iitLg=;
	b=VyZpkwYkwErbBnmYjxCcSXn3A7XHuHd/tqTo+GT3L2sFDzFIuxT9iusLx3h0qI7uYZ
	m46FP6omlor99pPAZ6FpzDhihflV6WoTWNgCJt89HY0fJUigr4n+eu3xBhmLI0sUjVfG
	2m0MYligacImjRtKEuk2bAMX/bxv/g6QfIBX0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=GK0bHmCQuWH0drgEX/60/9mTt/NglnzzSzLMENLfxOdjanRXQHi4tNKHYqAKC4TdsF
	/87pEqNcENWV8IIFCa6HkXkiICHwy3AmiKWnBsApC6dIdBSEtvDXrp8yUIeLHD1u7Hoo
	A6T1nKv164NH2+cb+0kjLUtTLbcovSC8xFqGI=
MIME-Version: 1.0
Received: by 10.231.121.69 with SMTP id g5mr2432660ibr.44.1258306565742; Sun, 
	15 Nov 2009 09:36:05 -0800 (PST)
In-Reply-To: <20091115124642.32154ff7@shiva.selfip.org>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
	<20091115124642.32154ff7@shiva.selfip.org>
Date: Mon, 16 Nov 2009 01:36:05 +0800
Message-ID: <ca0f59980911150936i58a5c3cejf3febdc0b2a3ce15@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 15 Nov 2009 17:36:11 -0000

On Sun, Nov 15, 2009 at 3:16 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> I just interested to know if the menu system is already there in grub2. My box is debian. Hope in a week I'll get the modification during package up-gradation.


Hi,

Binary package is only available for ubuntu karmic, although
installation from source code is not complicated if you follow the
steps in https://help.ubuntu.com/community/Burg

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


