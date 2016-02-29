Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaN3q-0007HX-Bi
	for mharc-grub-devel@gnu.org; Mon, 29 Feb 2016 07:36:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1aaN3j-0007GU-JZ
	for grub-devel@gnu.org; Mon, 29 Feb 2016 07:36:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1aaN3i-0008Iv-NZ
	for grub-devel@gnu.org; Mon, 29 Feb 2016 07:36:19 -0500
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:36060)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1aaN3i-0008Ir-J4
	for grub-devel@gnu.org; Mon, 29 Feb 2016 07:36:18 -0500
Received: by mail-yw0-x241.google.com with SMTP id h80so7619420ywc.3
	for <grub-devel@gnu.org>; Mon, 29 Feb 2016 04:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=aoHg2c99rjn3qM16tBC2NsJklFMXplM9XSd6MPkYiGw=;
	b=BLBy2/DfuEaWO2ZOzabFxdowq+b/wDIAo4uHdvhDreq+HpCvuWgp3sy8dXWl1/0sNr
	PGRMrQzyART5b3c7F3YOP/c16KOY8TbyCImPwolEWLveq8tm4Z1vs3zoLxpKeJyGxwYn
	81nITta3ytXtvpgtd0T0ahkjIkhobX5pfQLX1uwvKAd/cdelYXpIz9heVj7RjfRJZc+u
	eiAvZqMXybYjItTcsSutvr8KkJx9G5RlWppRMR5QYsi7V1IimrprTJCSGNbFRVE5u70i
	tuoli2OaJVZhbyib3P5M3e6CA2h/hhEWNXYexfz2Q7Ww/dtIzmwgDhBAdVIBhUa8ZLo9
	qGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=aoHg2c99rjn3qM16tBC2NsJklFMXplM9XSd6MPkYiGw=;
	b=E9tY3+GFMyAE7c/uzAY3PkEzDQwtiXK6VUsVcz72/Mka5+oR9Zi30YSRruaTCmtOc+
	mSOJKtXrbFcDz6hLaFVKrLGmbcqQJj47nNS7q8trsfLKl6Hf8Emcyexgr+mQF4Bfkgza
	/4RDQ06kacMx8K9FD/8C6ttEWr0Nv0jrSyAOMPHpq6pUmVL4gGnQGRnM90ROSvr/lHhH
	7Xv47V1PMFycF24LsnZWCrwAlc5P7Rg4y5vIYQ1RvatSbOlG8LND6BHK155q0NJ9sKF7
	RiWCt8FYFmlMK5SGn5QRR+y4bY61pDY8ctj52x4lKzx2XIGltSZoGrtqlDmgSgt4ggNZ
	gdwQ==
X-Gm-Message-State: AD7BkJJdtbF11GKNHk90IkzWdjHglVPvrDRjCLPDQntt2wTW1Wg34JqMxA7/70G5TQ0JUuX8cswpVqXO/esN1w==
MIME-Version: 1.0
X-Received: by 10.13.201.131 with SMTP id l125mr8987963ywd.150.1456749378027; 
	Mon, 29 Feb 2016 04:36:18 -0800 (PST)
Received: by 10.37.112.197 with HTTP; Mon, 29 Feb 2016 04:36:17 -0800 (PST)
In-Reply-To: <87ziuv9oxd.fsf@gmail.com>
References: <87ziuv9oxd.fsf@gmail.com>
Date: Mon, 29 Feb 2016 07:36:17 -0500
Message-ID: <CAEvUa7n=T=vpKw1D3xc5g9mK72a4qZ_bAfJNWBFRpLww3zpmRA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] Define the SMBIOS3 entry point structure on EFI
From: David Michael <fedora.dm0@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::241
Cc: Vladimir Serbinenko <phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Feb 2016 12:36:25 -0000

On Sat, Feb 20, 2016 at 2:12 PM, David Michael <fedora.dm0@gmail.com> wrote:
> This adds the GUID and includes it in the lsefisystab module.

Pinging to check if these two can make it into 2.02.

Side note:  I was trying a CoreOS snapshot the other day and noticed
they've applied these patches, so here is another use case for them.

https://github.com/coreos/scripts/commit/1f7c749b2d9693bf6a85bcbdea7b8dd4065a0924

Thanks.

David

