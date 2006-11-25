Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnoUf-00054q-RG
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 22:46:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnoUd-00053Y-HS
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:46:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnoUZ-00051k-Vu
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:46:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnoUZ-00051X-Mw
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:46:15 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GnoUZ-0007T1-C4
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:46:15 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id EB1373C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 07:35:44 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C8C163C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 07:35:44 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 04:46:13 +0100
User-Agent: KMail/1.8.2
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250410.21561.okuji@enbug.org>
	<1164425610.3827.20.camel@diesel>
In-Reply-To: <1164425610.3827.20.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250446.13574.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.188671, version=0.17.2
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Sat, 25 Nov 2006 03:46:19 -0000

On Saturday 25 November 2006 04:33, Hollis Blanchard wrote:
> That's exactly the point: there will be no difference. Both
> architectures will use 64-bit types.

No. Both should use 32-bit, because GRUB transfers control in 32-bit mode. 
Passing 64-bit addresses would be useless in this case. Note that the memory 
map information is 64-bit even in the previous version of Multiboot Spec.

Okuji


