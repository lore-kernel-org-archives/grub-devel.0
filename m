Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZpLA-0004Yn-PM
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 11:59:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZpL8-0004We-Ig
	for grub-devel@gnu.org; Sun, 31 Aug 2008 11:59:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZpL7-0004VF-3N
	for grub-devel@gnu.org; Sun, 31 Aug 2008 11:59:46 -0400
Received: from [199.232.76.173] (port=48160 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZpL6-0004V4-Ni
	for grub-devel@gnu.org; Sun, 31 Aug 2008 11:59:44 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:48192 helo=jenni1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KZpL6-00081H-CK
	for grub-devel@gnu.org; Sun, 31 Aug 2008 11:59:44 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni1.inet.fi (8.5.014)
	id 488F1534017BA324 for grub-devel@gnu.org;
	Sun, 31 Aug 2008 18:59:40 +0300
Message-ID: <48BABFF9.4000904@nic.fi>
Date: Sun, 31 Aug 2008 18:59:53 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080830235952.4c686b44@gamma.lan>	<48BA64B0.7070605@nic.fi>
	<20080831064323.1531de53@gamma.lan>
In-Reply-To: <20080831064323.1531de53@gamma.lan>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GSoC #08 vbeinfo enhancements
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
X-List-Received-Date: Sun, 31 Aug 2008 15:59:47 -0000

Colin D Bennett wrote:
> On Sun, 31 Aug 2008 12:30:24 +0300
> Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:
>=20
>> Colin D Bennett wrote:
>>> This patch adds more information to the vbeinfo output, including
>>> the video adapter VBE version, total video memory, and the color
>>> layout of each video mode.
>> Thanks for the patch. In it went with a slight modification.
>>
>> I think we need to get rid of those magic values there thou...
>=20
> Which magic values?

0x04 and 0x06 as used on memory model at least. There might be something
else, those were there already...




