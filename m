Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztw72-0000gj-6d
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 06:20:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60130)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw6z-0000fE-5y
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:20:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw6y-0001Xv-Cu
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:20:17 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:38096)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw6y-0001Xa-6q
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:20:16 -0500
Received: by wmeg8 with SMTP id g8so38601858wme.1
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 03:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=I9Oo7aiFO3XEOsM08va2i72buq0sNTHV/sZUbOb56QQ=;
	b=k8pT+dadyMzYd1WbOBvL8WGkH8g6qIQzHqJgkLU6BGF2Gg2WPXOKPOkHpOF2lPskEm
	rcNNbq50kAuy9uIEnYsfFyLcBiGTlsvcmtDlzAKSwbjOxULIMD9SfIESqo4hULoSri9Q
	X0AIPb1x7JjS0JWhWwUsLVhXL8ASGkZd81AwJBMpPeOB9auTbqHBBOpAtlNEj3y+PEDf
	KHB3EW17rVzCqUnmmpoODowGG+6Is8ezD9wZgWbQBW9tZICKFoSukgNsXkILnqBWvjCZ
	n9Y1wiRVS6IoKz9qaOfGtb78I8FgoBuT5Y4oczm7VMML86L1Y8H04s+363dzMJqpHekS
	jpyQ==
MIME-Version: 1.0
X-Received: by 10.28.91.72 with SMTP id p69mr26171873wmb.49.1446636015592;
	Wed, 04 Nov 2015 03:20:15 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:20:15 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:20:15 -0800 (PST)
In-Reply-To: <1446466341.3088.26.camel@citrix.com>
References: <1445645493-24798-1-git-send-email-pryorm09@gmail.com>
	<1446466341.3088.26.camel@citrix.com>
Date: Wed, 4 Nov 2015 12:20:15 +0100
Message-ID: <CAEaD8JOvpXsHUYvEp9yhnx0yNC1+JW1gw37+EYvK4TaXNrWyZg@mail.gmail.com>
Subject: Re: [PATCH grub-core/kern/xen/init.c] pvgrub2 xen cmdline xenstore
	var to grubenv
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114435b0d42d5b0523b53144
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::235
Cc: Mark Pryor <pryorm09@gmail.com>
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
X-List-Received-Date: Wed, 04 Nov 2015 11:20:18 -0000

--001a114435b0d42d5b0523b53144
Content-Type: text/plain; charset=UTF-8

.
>
> I think that is a fine
> behaviour to be starting with.
>
Whatever we do now, we're stuck with it. It's interface and almost
impossible to retire. We need a sane interface from day 1

--001a114435b0d42d5b0523b53144
Content-Type: text/html; charset=UTF-8

<p dir="ltr">.<br>
&gt;<br>
&gt; I think that is a fine<br>
&gt; behaviour to be starting with.<br>
&gt;<br>
Whatever we do now, we&#39;re stuck with it. It&#39;s interface and almost impossible to retire. We need a sane interface from day 1</p>

--001a114435b0d42d5b0523b53144--

