Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xe6oJ-0001tD-TZ
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 14:27:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44995)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe6oC-0001sJ-84
	for grub-devel@gnu.org; Tue, 14 Oct 2014 14:27:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe6o6-00028d-5x
	for grub-devel@gnu.org; Tue, 14 Oct 2014 14:26:56 -0400
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:62936)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe6o5-00028M-Vd
	for grub-devel@gnu.org; Tue, 14 Oct 2014 14:26:50 -0400
Received: by mail-wi0-f179.google.com with SMTP id d1so11009397wiv.12
	for <grub-devel@gnu.org>; Tue, 14 Oct 2014 11:26:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=SrnqDJqaZuTyoESyMzMXtNLQzoLsUK3pdCd92wWy5vI=;
	b=DGEhhDPj2evgF/kv8y3R7od9k7ZlnKmxQInaM8q44vUxw5kr4Yynw9NqS2GYDEqFIS
	DiBAc2WfdDzTP/WRIWjf6QEnA+lWY2HkySL7cMp1+QZ40TQlacRLHbBgJVrpxDYeGwvx
	IgSiyGvbcepfBhWubVJPO+MeW1TuZCIP4zZ5o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=SrnqDJqaZuTyoESyMzMXtNLQzoLsUK3pdCd92wWy5vI=;
	b=Xe82CiOoFhWXdRPx66UsOASpEfvpMBIEaAOlHvf86tJ8iVMuGOyg9AE9chLDLZQm+G
	VHxH3vDQPzlhPf/NA3ECKfHACiIgzhNBN7w2qQSm52RKxQOLuxo7/lbHywytzlwAktfZ
	hT9QTQVtzKcXRGPx9XLHSj2OxvJzTjXUbSpaYbUFBWGOyXeI54LWVXRfdW36XI/payU0
	RpkrtUeVohI6Xaodfqc/SUVIlrOijH+dj2aIXwFQuseT5IFL7eppbiF8kJYLKYymIYcU
	bUNBccdHKtV615vVwcW5fTtV77bu2uwDjLYBUhOzCsipi4oGFgAGh2bkmmatkbUf0Qd9
	TsEg==
X-Gm-Message-State: ALoCoQkQCSQyLfFjj+EeTXms+8/UzIcMIPvbZYtUsSsfx7SC9WC1fRGZzIsgU4+huAn+UYQweToD
X-Received: by 10.180.19.40 with SMTP id b8mr7342677wie.5.1413311208940;
	Tue, 14 Oct 2014 11:26:48 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.218.110])
	by mx.google.com with ESMTPSA id k2sm16581620wiz.18.2014.10.14.11.26.46
	for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 14 Oct 2014 11:26:47 -0700 (PDT)
Date: Tue, 14 Oct 2014 21:26:50 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: grub-core compile error on FreeBSD
Message-ID: <20141014212650.07a4fb7e@rsbsd.rsb>
In-Reply-To: <20141014203113.438fadd3@opensuse.site>
References: <20141014141443.10bac3ac@rsbsd.rsb>
	<20141014185959.050db631@rsbsd.rsb>
	<20141014203113.438fadd3@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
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
X-List-Received-Date: Tue, 14 Oct 2014 18:27:02 -0000

Hi Andrey,
> Could you test current master, it should fix it.

Compiles & installs very nicely now.
Used clang compiler (did not invoke USE_GCC=3Dany)

Thanks & regards.

