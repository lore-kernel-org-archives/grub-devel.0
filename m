Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhWoe-0003T7-RC
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 18:26:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhWod-0003SV-6n
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:26:51 -0500
Received: from [140.186.70.92] (port=33522 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhWoa-0003PF-MX
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:26:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhWny-0003do-Qb
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:26:11 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:41100)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhWny-0003dj-JU
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:26:10 -0500
Received: by fxm7 with SMTP id 7so6991565fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=seR1BotpR1I1VgGbbHCgewsQ/cm8o0v0ks6eULSULnY=;
	b=EH6ksQ5o450nIs6dtYD8h9clkgQLaYlylnltBumwLLGifm+b7RcXgAQGVpP1cLjUKu
	7knZWTiLMJttyulWkhoIDSBQNnBYTJT1FPRZ0dtsyW4q+NK13q1PfiO1rtwt+WIQ+kGm
	Ngk+pTql9mFc650fN6hRVnM+nmXoK9+FPRwQI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=YWkfK+3y+eEhO0pT0PvwMKs16Ox4yhIH+9stmXpQY20B0Pa2wEVpBQ4Q3sw2peCv+z
	mSI3408K/stK7HQv5ZPVjDBA3JCngGkOsFeQXcHKBITNJjE8ZP54CO3aCckxOlH8BepN
	ZhcCKa82NzV/oFVLbWNFIx8nuzhhUNe8mNaTQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.193.140 with SMTP id j12mr784014hbi.70.1266362769202; Tue, 
	16 Feb 2010 15:26:09 -0800 (PST)
In-Reply-To: <a5d587fb1002140426s4a33a70fn936686689608a5f6@mail.gmail.com>
References: <a5d587fb1002140426s4a33a70fn936686689608a5f6@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 17 Feb 2010 00:25:49 +0100
X-Google-Sender-Auth: 5f95fae4867f5ae2
Message-ID: <a5d587fb1002161525lfc54576wff83e58614028ed5@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: scrolling bug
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
X-List-Received-Date: Tue, 16 Feb 2010 23:26:51 -0000

Hello

is it by any chance possible that while the tests in grub_fb_scroll
check if the start is aligned the (width -1) which is added when
scrolling backwards is not?

This would explain why scrolling backwards is misaligned.

This would require to run non-32bpp mode but I am not sure how to tell
which mode I am running.

Thanks

Michal


