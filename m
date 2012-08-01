Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SwfKE-0000eg-D7
	for mharc-grub-devel@gnu.org; Wed, 01 Aug 2012 16:15:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1SwZXf-0007UA-Qg
	for grub-devel@gnu.org; Wed, 01 Aug 2012 10:04:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1SwZXa-00052M-0C
	for grub-devel@gnu.org; Wed, 01 Aug 2012 10:04:51 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:48118)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail.weber.wang@gmail.com>) id 1SwZXZ-00052B-Re
	for grub-devel@gnu.org; Wed, 01 Aug 2012 10:04:45 -0400
Received: by obhx4 with SMTP id x4so14865112obh.0
	for <grub-devel@gnu.org>; Wed, 01 Aug 2012 07:04:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=nouR1NEgvgS05cMyUnHDP2yYtcCpyCxTxcxhJdQw9dA=;
	b=q7wd6oAloby/ftkCF+eB4EN0/DZAkYYrL2hzNPFudlgJsHBgyREpSdh9GUmpomROwz
	livQTPdWHKjUoau1/T+QahwGxVs5FW3LAWjzkHOJsDz0N1Dwa4uFrHks5tIFGhtSjJmM
	5lnKcRfACELgZ0qYxQBj+9rckw1RUSo5dr/oWKEjrWISFytQRo4zBV9It2yPVZRUAGci
	GqkH6dxGH5hl9sOvluQXWTkVYUPFFnl14TOdCh3ksoWZT2E16DkaicUy1g8xVgIqsjYK
	3NFyfELBpht+vHkkM57MwZCcCv6dnLD26WeKORecJfwe+e+cKh/q0soUDMeDMM3Ap2He
	qXBw==
MIME-Version: 1.0
Received: by 10.182.174.70 with SMTP id bq6mr29368808obc.78.1343829885017;
	Wed, 01 Aug 2012 07:04:45 -0700 (PDT)
Received: by 10.60.130.229 with HTTP; Wed, 1 Aug 2012 07:04:44 -0700 (PDT)
Date: Wed, 1 Aug 2012 22:04:44 +0800
Message-ID: <CAAZN+A0ai08rXkEQzdu1=9G5QsReBuEU6hVNf9Cnje5C9w8w_w@mail.gmail.com>
Subject: A patch to enhance biosdisk initrd loading speed for grub2
From: Wang Weber <mail.weber.wang@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=e89a8f647bcfef5fae04c634c6a9
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-Mailman-Approved-At: Wed, 01 Aug 2012 16:15:21 -0400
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
X-List-Received-Date: Wed, 01 Aug 2012 14:04:57 -0000

--e89a8f647bcfef5fae04c634c6a9
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I am very interested in GRUB2. Recently I found that the linux initrd
loading speed (i386-pc) is quite poor compared with GRUB1. I compared
grub-1.98 with grub0.97, it is almost 7 times worse.

After checking the code of them, the reason is GRUB1 has a simple track
buffer for biosdisk, every time it tries to read a whole track from disk if
possible. For GRUB2, there is no such buffer, so it will read less than a
track every time. This greatly affects the performance of disk reading.

I see that grub2.00 extends the generic disk cache from 8 sectors
(grub1.98) to 64 sectors. This helps to increase the performance, however
it is still worse than GRUB1.

So I ported the track buffer from GRUB1 to grub1.98 and grub2.00, my test
with a USB stick shows that loading a 106M initrd (it is true, we use big
initrd), grub2.00 costs about 15 seconds, with this patch grub2.00 costs
about 11 seconds.

The performance increment is bigger on grub1.98 than on grub2.00, because
grub2.00 has a larger cache. However, I believe it is reasonable to add
additional buffer layer for specific architecture/platform. Specifically
for i386-pc, there is a legacy 63 sectors per track limitation, the
additional buffer greatly enhance disk reading performance.

I am very glad if you are interested in this patch, and I am glad to share
it with the GRUB community. Indeed, GRUB2 is a wonderful tool, you did a
great job!

Thanks,
-Wenbo(Weber)

--e89a8f647bcfef5fae04c634c6a9
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>I am very interested in GRUB2. Recently I found that=
 the linux initrd loading speed (i386-pc) is quite poor compared with GRUB1=
. I compared grub-1.98 with grub0.97, it is almost 7 times worse.=A0</div>
<div><br></div><div>After checking the code of them, the reason is GRUB1 ha=
s a simple track buffer for biosdisk, every time it tries to read a whole t=
rack from disk if possible. For GRUB2, there is no such buffer, so it will =
read less than a track every time. This greatly affects the=A0performance o=
f disk reading.</div>
<div><br></div><div>I see that grub2.00 extends the generic disk cache from=
 8 sectors (grub1.98) to 64 sectors. This helps to increase the performance=
, however it is still worse than GRUB1.=A0</div><div><br></div><div>So I po=
rted the track buffer from GRUB1 to grub1.98 and grub2.00, my test with a U=
SB stick shows that loading a 106M initrd (it is true, we use big initrd), =
grub2.00 costs about 15 seconds, with this patch grub2.00 costs about 11 se=
conds.</div>
<div><br></div><div>The performance increment is bigger on grub1.98 than on=
 grub2.00, because grub2.00 has a larger cache. However, I believe it is re=
asonable to add additional buffer layer for specific architecture/platform.=
 Specifically for i386-pc, there is a legacy 63 sectors per track=A0limitat=
ion, the additional buffer greatly enhance disk reading performance.=A0</di=
v>
<div><br></div><div>I am very glad if you are=A0interested in this patch, a=
nd I am glad to share it with the GRUB community. Indeed, GRUB2 is a wonder=
ful tool, you did a great job!</div><div><br></div><div>Thanks,</div><div>
-Wenbo(Weber) =A0</div>

--e89a8f647bcfef5fae04c634c6a9--

