Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPzNJ-0007ER-2E
	for mharc-grub-devel@gnu.org; Sun, 31 Jan 2016 16:17:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.orti.alcaine@gmail.com>) id 1aPzNA-0006uR-Hc
	for grub-devel@gnu.org; Sun, 31 Jan 2016 16:17:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.orti.alcaine@gmail.com>) id 1aPzN9-00085N-Ec
	for grub-devel@gnu.org; Sun, 31 Jan 2016 16:17:28 -0500
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:33626)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.orti.alcaine@gmail.com>) id 1aPzN9-000859-6K
	for grub-devel@gnu.org; Sun, 31 Jan 2016 16:17:27 -0500
Received: by mail-lb0-x22e.google.com with SMTP id x4so65678262lbm.0
	for <grub-devel@gnu.org>; Sun, 31 Jan 2016 13:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Pd4gdWsVp+nARFbqWLIvFXTrvx8FEM26fOWV/WaDeQ8=;
	b=e0deE+wFKGmtPQMcfGvdU+yepPY4CnWZN7ETcayQOMs6A525LJTTMb60RcdTomh+o+
	PhFEOiQS9I171huA2vDZzEaDFxXrEI5eOnsVP+BY2+OABDUS2vwYxyJLV8RMex5F23ys
	6Ra/BttqG1tlz2veye0+Rkn/DIkqEdvcf3oKdBjMVsozNCSp5EWSZx+ircEp12SI2iDK
	T5aDAjRm7AV3KJb9XKqZHjyaf4CAaIPZ+fTZ9Hczfuc7NiHRMu497DkBrs6U0/p79Peu
	WqIaSrf6KyY5zul7FXLFQUOThuRYGcHHirECwP4hJ7V2miquH7wOvCVlUROW2/qskewg
	Gq/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=Pd4gdWsVp+nARFbqWLIvFXTrvx8FEM26fOWV/WaDeQ8=;
	b=mi0fs48JdrSFl/Ar/twGQiLN76vtgmgUxCkUWL3ekLwWSxFrghPW0eRgy+CYc9QzZe
	9PuKFSlKa799keF2lQDyrksA4u/naZPsWxc9hL9D5eymSrDtqAYuhNA+ykOm/uE3LMrO
	g8DeCKmMmWkwhguXgiD8C1GSzyi3etj2Gl/Xdq4Qa78Su5SV4M5918U/Ovfd+1fuYcCq
	hJk8kzvJIk7VFe7m9Wbptqb1cbNxNDQkiVYtgJfPbTjSLLgnlb1oam05OWC0AiJhz1BM
	Sfib9EKaHI5tpytXefS/gFFFlrQQR1PxZNPb3EDIk8UaLv9kzWH+bmJJYcF6PGMZXdvW
	q1vA==
X-Gm-Message-State: AG10YOT43QGZ/FWmc94M1kz9EiX7GPAfoTzkbG+pnKXuYSFlmpM1nSMxJgdqolzBh7DifHlr2WMEMxGMmA+PDQ==
MIME-Version: 1.0
X-Received: by 10.112.139.164 with SMTP id qz4mr6923103lbb.41.1454275045847;
	Sun, 31 Jan 2016 13:17:25 -0800 (PST)
Received: by 10.112.59.228 with HTTP; Sun, 31 Jan 2016 13:17:25 -0800 (PST)
In-Reply-To: <1453999601-7706-1-git-send-email-arvidjaar@gmail.com>
References: <CAC+fKQW3LZDiuuEiGqWzK8Zkk=eRvJNs02LmEC9Y8v_M8OGrbQ@mail.gmail.com>
	<1453999601-7706-1-git-send-email-arvidjaar@gmail.com>
Date: Sun, 31 Jan 2016 22:17:25 +0100
Message-ID: <CAC+fKQVP4CshJiNOe=2v2ayODTXh6EHeL_RMMmFgbkbQ3iLsXg@mail.gmail.com>
Subject: Re: [PATCH] 10_linux: avoid multi-device root= kernel argument
From: Juan Orti Alcaine <j.orti.alcaine@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22e
Cc: grub-devel@gnu.org, jamespharvey20@gmail.com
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
X-List-Received-Date: Sun, 31 Jan 2016 21:17:29 -0000

2016-01-28 17:46 GMT+01:00 Andrei Borzenkov <arvidjaar@gmail.com>:
> If root filesystem is multidev btrfs, do not attempt to pass all devices as
> kernel root= argument. This results in splitting command line in GRUB due to
> embedded newline and even if we managed to quote it, kernel does not know how
> to interpret it anyway. Multidev btrfs requires user space device scanning,
> so passing single device would not work too.
>
> This still respects user settings GRUB_DISABLE_LINUX_UUID. Not sure what we
> should do in this case.
>
> Closes: 45709
>

This patch fixes my problem reported here:
https://bugzilla.redhat.com/show_bug.cgi?id=1294532
Now, the kernel root option is correctly generated as root=UUID=xxxx
instead of the broken multiline list of devices as before.

Thank you.

