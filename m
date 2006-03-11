Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FI1xR-0001Nd-NU
	for mharc-grub-devel@gnu.org; Sat, 11 Mar 2006 06:08:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FI1xQ-0001LP-Ik
	for grub-devel@gnu.org; Sat, 11 Mar 2006 06:08:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FI1xP-0001Kf-S5
	for grub-devel@gnu.org; Sat, 11 Mar 2006 06:08:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FI1xP-0001KO-OC
	for grub-devel@gnu.org; Sat, 11 Mar 2006 06:08:23 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FI20u-0000EV-RZ
	for grub-devel@gnu.org; Sat, 11 Mar 2006 06:12:01 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DEA5C3C006287
	for <grub-devel@gnu.org>; Sat, 11 Mar 2006 13:07:39 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 77A623C00622C
	for <grub-devel@gnu.org>; Sat, 11 Mar 2006 13:07:39 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 11 Mar 2006 11:08:23 +0000
User-Agent: KMail/1.8.2
References: <44107EAC.5030300@yahoo.com> <874q26ug9b.fsf@xs4all.nl>
In-Reply-To: <874q26ug9b.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200603111108.23859.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000178, version=0.17.2
Subject: Re: mkfs command in grub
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
X-List-Received-Date: Sat, 11 Mar 2006 11:08:24 -0000

On Friday 10 March 2006 21:44, Marco Gerards wrote:
> I think it is easy to implement this feature, and agree it might be
> useful in the cases you described.  I wonder how the other developers
> think about including such feature.

For me, this kind of feature is an OS's task rather than a boot loader's. Boot 
loaders should concentrate on booting up operation systems, and the other 
tasks should be left to each operation system. Making a filesystem is not 
related to booting, since newly created filesystems contain no boot 
information.

Okuji


