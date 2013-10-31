Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VbvEd-0002Fu-3s
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2013 12:36:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58253)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbvEU-0002Dd-Oy
	for grub-devel@gnu.org; Thu, 31 Oct 2013 12:36:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbvEN-00050i-Hu
	for grub-devel@gnu.org; Thu, 31 Oct 2013 12:36:30 -0400
Received: from mail-qa0-x22a.google.com ([2607:f8b0:400d:c00::22a]:35020)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbvEN-00050W-Dr
	for grub-devel@gnu.org; Thu, 31 Oct 2013 12:36:23 -0400
Received: by mail-qa0-f42.google.com with SMTP id w8so4643756qac.8
	for <grub-devel@gnu.org>; Thu, 31 Oct 2013 09:36:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=jJIpnrvCrzs5a2vdgNZD+3NafevQvcRNQK9sjOy1zTs=;
	b=FKxBu9SpLmm5ms1/C4WgykFX7ulvvhWETQ9uyoRAem6BrNYGBT9eT/NVfkdCJyWHxF
	curRS/3CgEzK+PyTJj/5D3BEVsZR+XleTw6XpjJPwjUcZOAk8Src5oOMLn0IhQghlMnd
	nZS8FTZpqaWW37n3IY1s/bQ1Ut7QsaZnz2rEM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=jJIpnrvCrzs5a2vdgNZD+3NafevQvcRNQK9sjOy1zTs=;
	b=EUKaTRQwLHEKqKidoPH0TzHT+XJ4c4Xo3s+0/f/NvX+JXuMFarQuHN/7HuTPqsUw3/
	xHg9PBUY/ss6Vaack9hJWDP0yEF9nh/47yVfSPqTAmc+Ib1YrruTNJb499tOqEoe750W
	En3HZ/ypqCdosa82E3HhO2Oof/6AZOiBSknVQElvPSJcpjTFy2lhsxWnf4b16hseHxDr
	JQrX/DmuAwIXRKZtfbiIhnMqE19KYQBSD3iHIEwbMWZUh5vtOdCYbjICn578t1b5+/CW
	pRIHlXSS4CT479yOk2BWfW+MZJHWnEmI/Dj4Hx0SG612ZKc0iuNsoCVYrE41La9wPztr
	Upxw==
X-Gm-Message-State: ALoCoQmyowC3jv9aGBj4xDTIY4agF7fxZ+r1UVDfXjubwpbxuZh1Lv2lYQW4AeNJfMj984IEuxlM
MIME-Version: 1.0
X-Received: by 10.49.88.3 with SMTP id bc3mr5405009qeb.30.1383237382822; Thu,
	31 Oct 2013 09:36:22 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Thu, 31 Oct 2013 09:36:22 -0700 (PDT)
X-Originating-IP: [94.123.153.163]
In-Reply-To: <20131031202434.5632881f@opensuse.site>
References: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
	<20131031202434.5632881f@opensuse.site>
Date: Thu, 31 Oct 2013 18:36:22 +0200
X-Google-Sender-Auth: 12UFx0oTYQcsHrgyDHVmVjwjww4
Message-ID: <CAPSTsksO9NGFXFEcgWFzj8zLH70NwwyLyArHGs_JDh0hYPsaDw@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22a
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
X-List-Received-Date: Thu, 31 Oct 2013 16:36:37 -0000

> What are sizes of size_t and int on your platform?

My system is amd4 running FreeBSD-9.2
If you require more information please instruct code to run from CLI for that.

