Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7Zs2-000748-5e
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 13:21:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7Zs1-000741-Bx
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:21:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7Zrz-00073p-Sp
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:21:13 -0500
Received: from [199.232.76.173] (port=47000 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7Zrz-00073m-OU
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:21:11 -0500
Received: from c60.cesmail.net ([216.154.195.49]:37138)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1L7Zrz-0002HP-Cf
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:21:11 -0500
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 02 Dec 2008 13:21:08 -0500
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 92F2534C6D
	for <grub-devel@gnu.org>; Tue,  2 Dec 2008 13:27:21 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1228241765.6267.67.camel@manoel-laptop>
References: <1228234160.6267.62.camel@manoel-laptop>
	<1228235726.32248.2.camel@dv> <1228241765.6267.67.camel@manoel-laptop>
Content-Type: text/plain
Date: Tue, 02 Dec 2008 13:21:06 -0500
Message-Id: <1228242066.32248.4.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: device.map
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Dec 2008 18:21:13 -0000

On Tue, 2008-12-02 at 16:16 -0200, Manoel Rebelo Abranches wrote:
> I had already seen that. Sorry I didn't explain myself clearly.
> In utils device.map is used because are they which create device.map
> (grub-mkdevicemap).
> But is device.map referenced in grub boot process?
> How grub uses it in boot and where is it utilized outside utils?

I don't think device.map is used in the boot process.

-- 
Regards,
Pavel Roskin


