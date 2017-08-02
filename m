Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcsT3-0008Mt-H9
	for mharc-grub-devel@gnu.org; Wed, 02 Aug 2017 08:09:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40101)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f.dehghan@aut.ac.ir>) id 1dcowC-0000ry-8j
	for grub-devel@gnu.org; Wed, 02 Aug 2017 04:23:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <f.dehghan@aut.ac.ir>) id 1dcow7-0002DE-6r
	for grub-devel@gnu.org; Wed, 02 Aug 2017 04:23:28 -0400
Received: from outgoing.aut.ac.ir ([194.225.34.16]:40345 helo=asg.aut.ac.ir)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <f.dehghan@aut.ac.ir>) id 1dcow6-0002AT-M4
	for grub-devel@gnu.org; Wed, 02 Aug 2017 04:23:23 -0400
Received: from [192.168.1.55] (port=35994 helo=mail.aut.ac.ir)
	by asg.aut.ac.ir with esmtp (Exim 4.82_1-5b7a7c0-XX)
	(envelope-from <f.dehghan@aut.ac.ir>) id 1dcovx-00023q-2g
	for grub-devel@gnu.org; Wed, 02 Aug 2017 12:53:13 +0430
Received: from mail-1.aut.ac.ir (192.168.1.40) by mail.aut.ac.ir (Axigen)
	with (AES128-GCM-SHA256 encrypted) ESMTPS id 3EAA18;
	Wed, 2 Aug 2017 12:47:25 +0430
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail-1.aut.ac.ir (Postfix) with ESMTP id 2BEB9104296
	for <grub-devel@gnu.org>; Wed,  2 Aug 2017 13:16:34 +0430 (+0430)
X-CTCH-RefID: str=0001.0A0C0205.59818BF1.023C, ss=1, re=0.000, recu=0.000,
	reip=0.000, cl=1, cld=1, fgs=0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aut.ac.ir; s=chmail;
	t=1501663594; bh=DW6Z1pJDjz4bg0qdrZd/+DIgckMjYbWSbtDIsmFx9sI=;
	h=Date:From:To:Subject;
	b=QYt/0Tw1LPCzbVg8tVmyPTjow/+zm/3Eyd6TAPdljWbO53tjbXknm87ht3vKAw40q
	A8aN7BvF1J/Y5GkIkYRYiYBHr+8P05SWHgrtQUTdc1ozFjEkUf/7ZOlKe1z6ANrZUy
	gi7uRxbKf+PLKN4fZ2AK/qCFo1Ofmbbsj+uG7J8Y=
X-Virus-Scanned: amavisd-new at aut.ac.ir
Received: from mail-1.aut.ac.ir ([127.0.0.1])
	by localhost (mail-1.aut.ac.ir [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id ssd51q7VoKcl for <grub-devel@gnu.org>;
	Wed,  2 Aug 2017 13:16:33 +0430 (+0430)
Received: from mail-1.aut.ac.ir (mail-1.aut.ac.ir [192.168.1.40])
	by mail-1.aut.ac.ir (Postfix) with ESMTP id C4A6D10032A
	for <grub-devel@gnu.org>; Wed,  2 Aug 2017 13:16:32 +0430 (+0430)
Date: Wed, 2 Aug 2017 13:16:32 +0430 (IRDT)
From: f.dehghan@aut.ac.ir
To: grub-devel@gnu.org
Message-ID: <442236060.25770.1501663592278.JavaMail.Chmail@mail-1.aut.ac.ir>
Subject: grub installer question
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_25769_1986515767.1501663592277"
X-Originating-IP: [5.112.149.103]
X-Mailer: Chmail 6.0.9_GA_2686 (Mozilla/5.0 (Windows NT 6.3; Win64; x64)
	AppleWebKit/537.36 (KHTML,
	like Gecko) Chrome/59.0.3071.115 Safari/537.36)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 194.225.34.16
X-Mailman-Approved-At: Wed, 02 Aug 2017 08:09:35 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Aug 2017 08:23:29 -0000

------=_Part_25769_1986515767.1501663592277
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi 

I am a newie in grub and kernel development. I want to change the grub package (grub-installer(1.117+deb8u1)) and source so that it install modules like LVM instead of making modules and load them in grub shell after install. Is there any way of doing this ? I am so confused about the package modules and Makefiles and can&#39;t trace them .

Thanks for your attention  :D

-- 
This email was Anti Virus checked by  Security Gateway.

------=_Part_25769_1986515767.1501663592277
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: 7bit

<html><head><style>body{height:100%;color:#000000;font-size:12pt;font-family:Times New Roman;}</style></head><body><p>Hi&nbsp;</p>

<p>I am a newie in grub and kernel development. I want to change the grub package (grub-installer(1.117+deb8u1)) and source so that it install modules like LVM instead of making modules and load them in grub shell after install. Is there any way of doing this ? I am so confused about the package modules and Makefiles and can&#39;t trace them .</p>

<p>Thanks for your attention &nbsp;:D</p>
</body></html><pre>
-- 
This email was Anti Virus checked by  Security Gateway.</pre>

------=_Part_25769_1986515767.1501663592277--

