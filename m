Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vbwc1-0001T8-U8
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2013 14:04:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51668)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbwbt-0001RX-Iw
	for grub-devel@gnu.org; Thu, 31 Oct 2013 14:04:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbwbm-0007YG-On
	for grub-devel@gnu.org; Thu, 31 Oct 2013 14:04:45 -0400
Received: from mail-qe0-x235.google.com ([2607:f8b0:400d:c02::235]:65304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vbwbm-0007Y5-Jp
	for grub-devel@gnu.org; Thu, 31 Oct 2013 14:04:38 -0400
Received: by mail-qe0-f53.google.com with SMTP id cy11so1963283qeb.26
	for <grub-devel@gnu.org>; Thu, 31 Oct 2013 11:04:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=S0vGXCtpsSvurRjQTwC0RHbylqBqsEtmOJwJLsjJxfA=;
	b=FMw5Tan+r7gWy61kiqroPlLxWmwpnDoeVJ6BTGraJmOxBDdWYr8yMYTdFhe8KIMmy9
	oV+c80Pw42gBc1rEdMIJRfttg4xFV5oTchpC7PHQtbNZo91iKzgEEpz3K9eCWnEmDu5d
	jwWZNqxiRSty9Ua1eGesvhjOZWKLuDXxGCnY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=S0vGXCtpsSvurRjQTwC0RHbylqBqsEtmOJwJLsjJxfA=;
	b=VS+HHwWjbzDxpzRPwQEuRAOnlcYePmqPOYI+z2RPXEsLNrNDZG18piBJ8gKvmSD04R
	aycLuB+ViYcRhOVSNdUdZUwSvhL57OELh07xMiEGfMfOAjXDX8u7SF9fw7Jxn45aOFlV
	az2AVGXo49B6WoHK+bBi+5vfb4euHrzFhmTxWmgrx0G+7BA/07+ToTaKzDoeVcGeaL3d
	tnX/VP9msFac4w09YCEbSjNw0kMLnqagTlmVIaqPjGdr94S7YugnLfx72kWEW1EAJ+ay
	BXV95Z+ERw/GEsQm7TNNflWf3BTpNVfjbxGPAMCSkYY/0rcSbySjSwzHPNjFHUs8woz9
	A6oA==
X-Gm-Message-State: ALoCoQkG1WYLzx9I4NbFk5drfmFMa/Y0gwcjGSiZjKf2Y85709ei3+SRCa1Sx6K/nvtRRWH9uqx4
MIME-Version: 1.0
X-Received: by 10.224.167.16 with SMTP id o16mr6952364qay.58.1383242677835;
	Thu, 31 Oct 2013 11:04:37 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Thu, 31 Oct 2013 11:04:37 -0700 (PDT)
X-Originating-IP: [94.123.153.163]
In-Reply-To: <20131031213211.4e91c3d1@opensuse.site>
References: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
	<20131031213211.4e91c3d1@opensuse.site>
Date: Thu, 31 Oct 2013 20:04:37 +0200
X-Google-Sender-Auth: 4YMSzbUblgxWbwHnM_cbLRarnV8
Message-ID: <CAPSTskv+fcbo6_LgFmH1rJoYnx9nFw3kNEsjcau=9rDNAkL1vw@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::235
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 31 Oct 2013 18:04:52 -0000

>> cc1: warnings being treated as errors
>> grub_script.yy.c: In function 'yy_scan_bytes':
>> grub_script.yy.c:2298: warning: comparison between signed and unsigned
>
> It is a flex bug which is hidden on platforms where sizeof(size_t) >
> sizeof(int).

Nothing I can do about flex, so then I just wait for the fix? Then
grub-on-zfs-amd64 also waits for upstream. Whatever you suggest...

