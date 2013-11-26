Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlN7o-0000Ry-IK
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 13:12:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlN7g-0000RP-Lb
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:12:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlN7a-00024a-O0
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:12:32 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:59476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlN7a-00024L-GS
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:12:26 -0500
Received: by mail-lb0-f181.google.com with SMTP id q8so4798656lbi.12
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 10:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=jlvb1u5sKH0J2bahnftk8Cm73wsSIgGDbsHX8Wqa6kQ=;
	b=Ur7/tB+RifEuS8GSHl1TS8Ory+7vANPcEX3UlhbuM9WsbsNRT2GywzAVu2WDRJvlhq
	0JiVp0qt0qMXAeWGaWPzdXkbGunL3WrzkhRmNmPQ3F1lUCoSIky7nLf/Zd8zmek+9ESE
	qV4KMoZpo1G2ophnFgVuS4faI0mZS3m3mzMDO3ehDoOXuVQHfj1jOoVIocv5dbUFykNj
	IEqobBBwqG5YHvWOneSRCbChYDEqbVvUe5eIAp+8Z9U4iBHpzO7CPT9b9gTfzvdhUB5j
	OTRPL0NjTRWmkXgXKzNn+MeTRmjOaLfaLUWkiUZUURhZf4XULCjtBqwODxzae7OyJvo4
	tlpQ==
X-Received: by 10.112.189.202 with SMTP id gk10mr20592689lbc.11.1385489543126; 
	Tue, 26 Nov 2013 10:12:23 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113])
	by mx.google.com with ESMTPSA id m5sm51023585laj.4.2013.11.26.10.12.22
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 26 Nov 2013 10:12:22 -0800 (PST)
Date: Tue, 26 Nov 2013 22:12:21 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [Xen-devel] pvgrub2 is merged
Message-ID: <20131126221221.3fe316e3@opensuse.site>
In-Reply-To: <5294E157.90708@m2r.biz>
References: <527EA084.6000706@gmail.com>
	<20131110084753.540b0107@opensuse.site>
	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>
	<5283DD8F.5080103@gmail.com>
	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>
	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>
	<52850918.1040406@gmail.com>
	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>
	<52851D28.1090905@gmail.com> <52851D77.6060203@gmail.com>
	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>
	<5285440B.2040301@gmail.com> <5293733B.3090604@m2r.biz>
	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>
	<5294E157.90708@m2r.biz>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::235
Cc: Vladimir =?UTF-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>, fabio.fantoni@m2r.biz,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	M A Young <m.a.young@durham.ac.uk>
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
X-List-Received-Date: Tue, 26 Nov 2013 18:12:38 -0000

В Tue, 26 Nov 2013 18:58:47 +0100
Fabio Fantoni <fabio.fantoni@m2r.biz> пишет:

> 
> I have also another question:
> Is possible specify multiple path where search the grub.cfg for support 
> all mainly distributions and add a custom cfg path support taking it 
> from arguments?
> 

You can do something like

if search --set root --file /boot/grub2/grub.cfg ; then
  configfile /boot/grub2/grub.cfg
elif search --set root --file /boot/grub/grub.cfg ; then
  configfile /boot/grub/grub.cfg
elif ...
  ...
fi

If xen provides way to pass arguments to kernel, it sure could be
implemented as arguments to grub. Actually someone asked for a way to
pass arguments to grub on EFI, so this could share implementation.

