Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0yj-0003Lt-H4
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:37:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43125)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gN0yh-0003Lj-Op
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:37:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gN0yc-0007t5-A0
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:37:28 -0500
Received: from mail-it1-x143.google.com ([2607:f8b0:4864:20::143]:55932)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gN0yZ-0007sO-Dr
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:37:24 -0500
Received: by mail-it1-x143.google.com with SMTP id o19so16570501itg.5
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=PiljlhIbqjvit+Yv6TWg8bVlRWSpEBRk/znEArSajVY=;
	b=tmR71ZJyYPI1eBlEJ5djj6KhCXdJDuOJA1J+GzRPVzUpoHGRGkueEFUdquhkjpW308
	0R9aFXI/Gclh3drjEMRGWxhJSzjvhLCVepScUfj74kMq86kCjSyN+kdmUSss5TzVo24m
	ZtCbhifxKLyjgWU6ItoEF//VaB/iNHuq9jYuZPwn0s8CQ7sOVCkAi5adMx2LfHSWZFLf
	lpRIB/M8u6WUwKdiFJRuENzn/WRky2bpEkfgXgwplpUJTUpkBE9MMo8ZN2enQrFTPMJC
	qcp0LOfVcYKNM/TCjeSwQTqNujLwAPl6PVS7mMSzkW8MhzQKz3W1tKDCBBX6NaaBLHym
	3Ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=PiljlhIbqjvit+Yv6TWg8bVlRWSpEBRk/znEArSajVY=;
	b=iOhGG//VNgtZbZ+U4Z/vHAyGYt0polLe7vH1VXSvvDJt9Ot708WNp3BXFyB0Z9Tyv8
	2Q0O6dxL7X/OVFfV8vuK7+yBw16zhfoMQTMYRI0UZay3aI3aIkxOFVb5VOZaJOLFX9iw
	HXovQQhe9sl3Nx2Quh2lAAfCDU+tCS9dXLb2cczpGB7qiTyOCvO+//GZuej4e0fSKE9G
	21BXcIFoZmiYTv6NO7kZib6DECRUr7cGIP07gvYEb4loWXOWBLLe2SFs3QOvMV7bqrPd
	cvP76YMAfoIVw+frY4N0JkEfZRN2nJ6D9+XcT6tz/bD/Ca8MN491TW8TCqVeXOHaMzb1
	Tm4A==
X-Gm-Message-State: AGRZ1gJNKDgPltfuRJPfAuVsZ3CTlIVvFEaY9dlDnqbRtZoP4U63fu1t
	nieeaouc0RHyFFgQipNlGBGAwBmhd/AxHiTX0H9dKTHk3b8BdA==
X-Google-Smtp-Source: AJdET5eZw9QElGDdRbBjkvzq/Fje0vfJkwZ3XVOATaBYuWaH7FyiKe8yt/CLShMFQMbmGJIMpPtG2zLQOJW0IWicZmo=
X-Received: by 2002:a02:780c:: with SMTP id p12-v6mr3022403jac.6.1542224240475;
	Wed, 14 Nov 2018 11:37:20 -0800 (PST)
MIME-Version: 1.0
References: <20181109234103.207730-1-matthewgarrett@google.com>
	<20181114164512.pqwt25qx4wyq7xd3@tomti.i.net-space.pl>
In-Reply-To: <20181114164512.pqwt25qx4wyq7xd3@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Thu, 15 Nov 2018 08:37:07 +1300
Message-ID: <CACdnJusfv9knJEYFqcq4ycFEh6uKa3mPDvf6Eq-Hg8SS6RocSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] verifiers: Verify commands executed by grub
To: dkiper@net-space.pl
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::143
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Nov 2018 19:37:32 -0000

On Thu, Nov 15, 2018 at 5:45 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> Except lack of SOB patch LGTM. May I add your SOB before pushing this
> patch. Or you can repost it with

Feel free to add my SOB.

