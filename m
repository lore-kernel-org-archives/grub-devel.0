Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2H89-0006NK-F6
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 05:47:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54250)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X2H81-0006Bv-Nd
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:47:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X2H7t-0003EF-HZ
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:47:01 -0400
Received: from mail-we0-x22a.google.com ([2a00:1450:400c:c03::22a]:46627)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1X2H7t-0003CW-9s
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:46:53 -0400
Received: by mail-we0-f170.google.com with SMTP id w61so10923203wes.29
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 02:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=25Lb1drK4dh/3gUM/Y3vKSSV5gO5a1pQwVUvrzPq+iY=;
	b=UjIxepvWllrPfRZqV5s+tgDdPGw7Zuk7ByGGL9JI1gJ8L9gEk0uFfIW5ZWLqxHbqp+
	gS3fS0RlK5mNGZba5qEzL6d1Y35ZKQsNbGucPFCWpZ/U9oPd12KnnJSd38297dsqLzvU
	kBOOLKa/JKYJM3+wHElp3VRV6CGQgrUFC4rVU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=25Lb1drK4dh/3gUM/Y3vKSSV5gO5a1pQwVUvrzPq+iY=;
	b=AtU02+xlPz8TREERF3ghs6uMSLJZvSUMvmIDaJ4whuz3LJgvsEnuTL9vOGyyNqYqTk
	/wj8szzC1f5HwY0iZA2/weY7uuFvbTKr/pXJSs+VacrhHClg4940k7W4ekiW69i9adGg
	BRyrp5HwXN6/bceD8vr6SZZsacKwkmgvDoJPXw9otttVWuJEY/dpinX7abMZqvEeoww2
	QOtdenbd4gJbRpTs69+PHlP8l06/VdxJjxuTduW+SlrOirFxZuXX9Ou4tlHGRcb2X+C5
	iXFC1rNINuh7oaClGcyU1a5f5BK4Z80kz9UsGz8haPTUTYOT088VkLN92BJPWwhJqAPu
	lysQ==
X-Gm-Message-State: ALoCoQkPMhMezF/hJ5V/SdlLASdpczRn1GcKJOR0yf8YavpW3qPAZ8AfDC3JoK8nR33nvlDQ64SH
X-Received: by 10.194.185.238 with SMTP id ff14mr35662054wjc.9.1404294412219; 
	Wed, 02 Jul 2014 02:46:52 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.211.146])
	by mx.google.com with ESMTPSA id o9sm6630812wib.22.2014.07.02.02.46.50
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 02 Jul 2014 02:46:51 -0700 (PDT)
Date: Wed, 2 Jul 2014 12:46:50 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel@gnu.org
Subject: Chainloadig from grub2 to isolinux
Message-ID: <20140702124650.683dd1a1@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22a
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
X-List-Received-Date: Wed, 02 Jul 2014 09:47:07 -0000

Is there a method to chainload from grub2 -> grub_older
and grub2 -> isolinux?

Most live-cd's use an isolinux configuration with many menu items
embedded in the isolinux layer.

Instead of spending time trying to guess at these, a chainload boot
would be most helpful.

Thanks and Regards.

--=20
FreeBSD_amd64_11-Current_RadeonKMS

