Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TSMRa-0001le-5s
	for mharc-grub-devel@gnu.org; Sun, 28 Oct 2012 02:33:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58478)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <james.dutton@gmail.com>) id 1TSMRX-0001lR-WD
	for grub-devel@gnu.org; Sun, 28 Oct 2012 02:33:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <james.dutton@gmail.com>) id 1TSMRX-0001aE-2w
	for grub-devel@gnu.org; Sun, 28 Oct 2012 02:33:55 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:64430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <james.dutton@gmail.com>) id 1TSMRW-0001YC-S8
	for grub-devel@gnu.org; Sun, 28 Oct 2012 02:33:55 -0400
Received: by mail-ee0-f41.google.com with SMTP id c4so1909949eek.0
	for <grub-devel@gnu.org>; Sat, 27 Oct 2012 23:33:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=m4HLkO+2hW51ayOvOr9X8dd1ijD3PPDQakm5ClZi9/o=;
	b=IpX3msvCQzezBygCA8Qy03Ytcg5VmyD0LSTKCssrvZ4rBZePM0ihM+IWGbcyopYU0Z
	l/MDx+S3pSTToR2vG83FRIJJvS0LOzxs+RSo9fVuf/JdAijwebkhQYdD5ZMyc5p5po0j
	2sZItqTtRlP1dgPMoH9qHPZ5owLhgSk4uQSJ2qMUz4jVdvjR+WkI93bjrV7ELPLuv3ci
	2bY0o+lnLcdo5K8wGNGlk6Yac598F+zN0F86ue8LWO2zDBJcierkkCFEz4oHugNhKd+p
	rbFy5XHKP0U4gi3rR3PKPESqz+ZJeobdrXBkOhoRlPM7eXkDz4kDDQZC6GpUyNEe3kwv
	pvfA==
MIME-Version: 1.0
Received: by 10.14.173.67 with SMTP id u43mr49103862eel.27.1351406033438; Sat,
	27 Oct 2012 23:33:53 -0700 (PDT)
Received: by 10.223.4.142 with HTTP; Sat, 27 Oct 2012 23:33:53 -0700 (PDT)
Received: by 10.223.4.142 with HTTP; Sat, 27 Oct 2012 23:33:53 -0700 (PDT)
In-Reply-To: <COL111-W5918EC97EB7D012F60EC1890AD0@phx.gbl>
References: <5hafxin601eeac13md39jisn.1347194040233@email.android.com>
	<COL111-W5918EC97EB7D012F60EC1890AD0@phx.gbl>
Date: Sun, 28 Oct 2012 06:33:53 +0000
Message-ID: <CAAMvbhFz+LsuQgH74RZEpG40q9Ow0fC=+NUAkzjn_1G7BUYqYw@mail.gmail.com>
Subject: RE: RE : Full Disk Encryption (including
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b621fba92084804cd18bc1d
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Sun, 28 Oct 2012 06:33:56 -0000

--047d7b621fba92084804cd18bc1d
Content-Type: text/plain; charset=UTF-8

>
> Once again, thanks for any help. Pardon any newbie mistakes I may be
making. It's a learning experience for me and I am hoping this would be a
good exercise in understanding how it all works.
>
my guess is this is one of two things:
1) the initramfs does not have the correct usb drivers to see the device at
boot time.
2) the device id you are using is wrong.

--047d7b621fba92084804cd18bc1d
Content-Type: text/html; charset=UTF-8

<p><br>
&gt;<br>
&gt; Once again, thanks for any help. Pardon any newbie mistakes I may be making. It&#39;s a learning experience for me and I am hoping this would be a good exercise in understanding how it all works.<br>
&gt;<br>
my guess is this is one of two things:<br>
1) the initramfs does not have the correct usb drivers to see the device at boot time.<br>
2) the device id you are using is wrong.<br>
</p>

--047d7b621fba92084804cd18bc1d--

