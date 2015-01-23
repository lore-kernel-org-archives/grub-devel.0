Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEj8N-000653-IA
	for mharc-grub-devel@gnu.org; Fri, 23 Jan 2015 13:39:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45015)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEj8L-00064m-Mv
	for grub-devel@gnu.org; Fri, 23 Jan 2015 13:39:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEj8I-0006t1-Gv
	for grub-devel@gnu.org; Fri, 23 Jan 2015 13:39:05 -0500
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:48127)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEj8I-0006su-9p
	for grub-devel@gnu.org; Fri, 23 Jan 2015 13:39:02 -0500
Received: by mail-lb0-f176.google.com with SMTP id z12so8533858lbi.7
	for <grub-devel@gnu.org>; Fri, 23 Jan 2015 10:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=ye556ooHRlRGXSkgewX5abtajYwi8KmvxFa1Fi110jE=;
	b=auSN5HVK9j5ohIT4/62wzQXU2pwLQ8CLF2JAbf/TnkNYaH0RSjobmHL/wIU2IY0kVL
	4pRSmEfiBClbuSH+EY5FWV3J9RzO6JAVrxPTzdOCZuU1FBVvbgmBcOAKW3MiT4GkTLRq
	60pWqHUirUoJMS5oJ5D0UU9O1Yx/BvmW5WH6Tu7hak+QJGCmKtCPnNj4kaUcicMjJQya
	n/4QrhpO4pu7x6DQDXCn3kQFPw7o/KPuU3YS+dBpJq6Teq4+jHpAO4+1ujPkGyw+Z4ro
	mc4DXUuvizuwT4T5mHYCvzRrQf1Xh4qSRk91DeKiMV6ntCg6A2kbk+wt7uwuI0dYoIxJ
	XDyQ==
X-Received: by 10.112.99.71 with SMTP id eo7mr9089216lbb.26.1422038341487;
	Fri, 23 Jan 2015 10:39:01 -0800 (PST)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id lk6sm652684lac.1.2015.01.23.10.39.00
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 23 Jan 2015 10:39:00 -0800 (PST)
Date: Fri, 23 Jan 2015 21:38:59 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: gnulib update policy
Message-ID: <20150123213859.52a50809@opensuse.site>
In-Reply-To: <20141207203457.04a30cc0@opensuse.site>
References: <20141207203457.04a30cc0@opensuse.site>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Fri, 23 Jan 2015 18:39:06 -0000

=D0=92 Sun, 7 Dec 2014 20:34:57 +0300
Andrei Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> I have two pending patches for gnulib; each one is included upstream.
> What is the policy in this case - update individual files, add patches
> to be applied at autogen step or update from upstream (latter I'd
> rather avoid at this stage)?

ping?

