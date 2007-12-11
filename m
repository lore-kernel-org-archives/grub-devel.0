Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2BsJ-00012O-IT
	for mharc-grub-devel@gnu.org; Tue, 11 Dec 2007 15:38:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2BsH-000122-PT
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:38:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2BsH-00011q-7E
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:38:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2BsG-00011m-Tb
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:38:41 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1J2BsG-0002WM-LK
	for grub-devel@gnu.org; Tue, 11 Dec 2007 15:38:40 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id 145119407B; Tue, 11 Dec 2007 21:38:39 +0100 (CET)
Date: Tue, 11 Dec 2007 21:38:39 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071211203839.GC28991@boeglin.org>
References: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
	<200712020112.53541.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <200712020112.53541.okuji@enbug.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Additional EFI definitions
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
X-List-Received-Date: Tue, 11 Dec 2007 20:38:42 -0000

Le Sun, Dec 02, 2007 at 01:12:53AM +0100, Yoshinori K. Okuji a =E9crit :
> Do you know what these drivers are?

Here are a few of them:

F122A15C-C10B-4D54-8F48-60F4F06DD1AD:
(probably) legacy bios protocol

BC6D08DC-865D-4FFE-8B7A-FB5FB04F12F1:
(probably) legacy bios platform protocol

D3709BB4-B194-4B71-B9C0-DBD8D2DA97AD:
legacy interrupt protocol

208117F2-25F8-479D-B726-10C10BED6DC1:
legacy region protocol

9F2A114A-834B-4916-945C-1C09F4944819:
switches the controller to IDE mode, using boot script protocol

29CF55F8-B675-4F5D-8F2F-B87A3ECFD063:
(probably) driver binding and driver configuration protocols

For two of them, I don't have a clue yet, and two of them are not present=
 in
the firmware of my machine.


Alex


