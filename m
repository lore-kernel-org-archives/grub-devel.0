Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4pom-0000Fn-G6
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2011 03:27:52 -0400
Received: from [140.186.70.92] (port=42210 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4poj-0000F9-Bc
	for grub-devel@gnu.org; Wed, 30 Mar 2011 03:27:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q4poh-0001Rl-QA
	for grub-devel@gnu.org; Wed, 30 Mar 2011 03:27:48 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63595)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q4poh-0001Rb-J8
	for grub-devel@gnu.org; Wed, 30 Mar 2011 03:27:47 -0400
Received: by wwb39 with SMTP id 39so992352wwb.30
	for <grub-devel@gnu.org>; Wed, 30 Mar 2011 00:27:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	bh=FNJ68vUR53IHOVYmjdFs547nOuMGqLAz6hHJaNXEE0Y=;
	b=YKy0T/c/9OUAfC87lhLmA7AwNskwhYgeudVKiPe5o+9OGStQm0F9HHQZ5f9M0IMKQo
	ThltVOIQCcs6N6sl+lRcBe2/TrzKGkLukHp9DsOeO3c+atf9Pu0k1z6PLFVxMM0Vdrmd
	nSq4oRxRjxWoipjobKsDdJPaEw51FR1IQDe2o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=veB7W9sfmMA8PF08XnR4yAvmKm0LBg6K1C88pqgwPQkMf8ysVLg1NBsh8//lnYFS5/
	N55VTfgERfsiDUFEXVcWwmFF3bXP51NbvpJmtDUyxap9/hwM6cWMEBSnsGzT9hUnrhJR
	r4Db1d8DuOfjOitFNPMZ/w91Y5uXY0s17UR1Q=
Received: by 10.227.7.150 with SMTP id d22mr845714wbd.187.1301470066623;
	Wed, 30 Mar 2011 00:27:46 -0700 (PDT)
Received: from debian.x201.phnet (gprs47.swisscom-mobile.ch [193.247.250.47])
	by mx.google.com with ESMTPS id x1sm2847283wbh.53.2011.03.30.00.27.44
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 30 Mar 2011 00:27:45 -0700 (PDT)
Message-ID: <4D92DB69.8030106@gmail.com>
Date: Wed, 30 Mar 2011 09:27:37 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: =?UTF-8?B?RnLDqWTDqXJpYyBCb2l0ZXV4?= <fboiteux@calistel.com>
References: <20110204151850.5b7834c3@prem6s>	<4D8A4B4C.3090307@gmail.com>
	<20110330084659.2f9f77c3@prem6s>
In-Reply-To: <20110330084659.2f9f77c3@prem6s>
X-Enigmail-Version: 1.0.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: terminal_input=at_keyboard not working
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
X-List-Received-Date: Wed, 30 Mar 2011 07:27:50 -0000


> 	Hello Vladimir,
>
>   I've tested your patch (adapted a little bit) on latest Debian's
> grub-pc package (1.99-rc1-6), and it worked well, my HP laptop doesn't
> freeze at Grub boot, and I can now use my custom keyboard layout !
>
>  =20
Committed upstream. Thanks for testing



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



