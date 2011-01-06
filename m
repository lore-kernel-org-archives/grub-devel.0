Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PasMk-0005Kv-Pz
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 11:07:06 -0500
Received: from [140.186.70.92] (port=54153 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PasMj-0005Kn-6e
	for grub-devel@gnu.org; Thu, 06 Jan 2011 11:07:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PasMh-0006JF-8G
	for grub-devel@gnu.org; Thu, 06 Jan 2011 11:07:04 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.121]:42261)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PasMh-0006GO-5L
	for grub-devel@gnu.org; Thu, 06 Jan 2011 11:07:03 -0500
Authentication-Results: cdptpa-omtalb.mail.rr.com smtp.user=psusi@cfl.rr.com;
	auth=pass (PLAIN)
X-Authority-Analysis: v=1.1 cv=Inhw+Jdt7z1D3BivGPfn2aw54OvUEJw5lAn/booRZkE=
	c=1 sm=0 a=8nJEP1OIZ-IA:10 a=pg4Dpxby4z7sZisWVyJ9NA==:17
	a=OGpklcynjK58fuCYm84A:9 a=-yxOP19j2qI8mlk126L0HVcMeCkA:4
	a=wPNLvfGTeEIA:10 a=pg4Dpxby4z7sZisWVyJ9NA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 72.242.190.170
Received: from [72.242.190.170] ([72.242.190.170:2694] helo=[10.1.1.235])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTPA
	id DF/BE-13137-298E52D4; Thu, 06 Jan 2011 16:06:42 +0000
Message-ID: <4D25E9A3.1070902@cfl.rr.com>
Date: Thu, 06 Jan 2011 11:11:15 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.2.13) Gecko/20101207 Thunderbird/3.1.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Enigmail-Version: 1.1.1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: EFI disk IO
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Jan 2011 16:07:06 -0000

IIRC, EFI provides filesystem IO support, so I was wondering: does
grub-efi use the EFI file IO calls, or does it still use its built in
partition and fs parsing modules, and only rely on EFI for the low level
disk block IO?

It seems like you would want to build the grub fs modules as EFI drivers
to extent the entire EFI system if needed, and rely on EFI for file IO.

