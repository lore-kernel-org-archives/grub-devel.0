Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vbqc6-0006Lp-FD
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2013 07:40:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46496)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbqbz-0006JY-LH
	for grub-devel@gnu.org; Thu, 31 Oct 2013 07:40:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbqbu-0000Zz-9x
	for grub-devel@gnu.org; Thu, 31 Oct 2013 07:40:27 -0400
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:61887)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbqbu-0000Zv-4J
	for grub-devel@gnu.org; Thu, 31 Oct 2013 07:40:22 -0400
Received: by mail-qc0-f175.google.com with SMTP id e16so1542773qcx.6
	for <grub-devel@gnu.org>; Thu, 31 Oct 2013 04:40:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=tOpuwdfRacbPEP5CtIWA9SyIfbD5pS4VZ9Xm62zw6NU=;
	b=KAf7rGNr8e81kIc2BUerNEOKYRv7jlBk+2g7LjbTO4tGJGkDKlA0xoGKrfScVlMNw9
	dnkISJF6yTclBRUrqV1ZZUfuTCb13Muz2mjXni57fCtIQcC+9rrQFAFEiNbyvkvTiIxX
	n5Luxv5rsc+a3cA7dHugOjUyK/RqTCiev0nvQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=tOpuwdfRacbPEP5CtIWA9SyIfbD5pS4VZ9Xm62zw6NU=;
	b=AMcDiE1L3028p0+Xtz2x1TwCkMeVIVqD8pFkKYXXQn0J8gFiuvAuLU+ov3rhA1PeFa
	FGFiqsolxhD7Az0hm43XUVs1jmmNR/GnU+12ruUmxj3IPt3x2eY7/j+ep6xxL/fSqKuL
	KLDjuDHS9B2JRZAGkbHEZoA21q69rQT/p0ZidcVtb7AEwV8x3Zu7rRfmsGEeioJ2jtUd
	dhRBWzD1pPTtFvRe29zqmaDsb1YFGc3Pl+RRbLks03FTzjoDm3N3qJ0AT6RRVfkwiVkh
	jXXeJMzvNZSVlJAY738FxvICvnnle5aaxGvLgvmH1BxmE9PnjQOY9/8n4O5/Uk/iaVen
	Vimw==
X-Gm-Message-State: ALoCoQl1egEeOnr8TdM4LNwlLE0UIPibnnKssKiPwasYtwwihrQjJD3WWsbCFDZ6R3wRvZtMVzED
MIME-Version: 1.0
X-Received: by 10.49.131.39 with SMTP id oj7mr3362763qeb.40.1383219621424;
	Thu, 31 Oct 2013 04:40:21 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Thu, 31 Oct 2013 04:40:21 -0700 (PDT)
X-Originating-IP: [83.66.211.57]
In-Reply-To: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
References: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
Date: Thu, 31 Oct 2013 13:40:21 +0200
X-Google-Sender-Auth: DEO3hwql1Yf9ExeLbaSjcsSS9kA
Message-ID: <CAPSTsktVrk4Ux3iA=EnfzxJFsPuMxqBE4jjA6H755c9aqHTTMQ@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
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
X-List-Received-Date: Thu, 31 Oct 2013 11:40:32 -0000

switched local repo to git (git://git.savannah.gnu.org/grub.git)

Compile error persists as advised in previous mail

