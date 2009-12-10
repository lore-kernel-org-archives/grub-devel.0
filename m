Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIdFB-00067h-Mn
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2009 02:15:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIdF9-00067C-CX
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:15:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIdF8-00066m-RG
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:15:18 -0500
Received: from [199.232.76.173] (port=36055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIdF8-00066j-JH
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:15:18 -0500
Received: from qw-out-1920.google.com ([74.125.92.148]:53200)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NIdF8-0001V5-D0
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:15:18 -0500
Received: by qw-out-1920.google.com with SMTP id 5so1093783qwc.32
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 23:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5EErfpOJxm/HVQAqOJw1I8OHb37R9cbUT81sr3/t/6c=;
	b=XbAoXav9TS1oEFMfXFAsDF5DJHuCrdi03E+sIkCvLRmZAIPUB5fKdmb6ShSVlvKTuX
	y8KgQXMEmIuVRyBpHgpK/G19mtLnknDNJODfqdF8sw6iPFYuxa7MTBOQ6Iup955zeg1J
	pV4PYwOtnK6BFpgJNPH9dIKnlVOr+RAVRb6T0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=snSlFsjOtVcbJrI/L+2VhcesYcdH+EK7licEoE3iOROlXByVY3s1Z/VXH0Jyp3FkBF
	aiI1XckblckeZ5PmIrp6Q1PzL2iZlWi6GME7aH474RqzeTbY1L5AmCfqWZnKY0PBsalm
	HPik1hSATdvUPgfnzV58A0DfvBdB3ui46wZKk=
MIME-Version: 1.0
Received: by 10.224.88.199 with SMTP id b7mr6267630qam.298.1260429317682; Wed, 
	09 Dec 2009 23:15:17 -0800 (PST)
In-Reply-To: <20091209214516.GE7093@thorin>
References: <20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
	<20091207140516.GE5895@thorin>
	<20091207.115033.240951842.davem@davemloft.net>
	<20091207202339.GA10277@thorin> <4B1D7267.3080301@gmail.com>
	<20091209214516.GE7093@thorin>
Date: Thu, 10 Dec 2009 12:45:17 +0530
Message-ID: <d019d53c0912092315w61ae25c1xc48fda0fa57e444@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Broken common.rmk change
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Dec 2009 07:15:19 -0000

On Thu, Dec 10, 2009 at 3:15 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Dec 07, 2009 at 10:23:51PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
>> Seth proposed a hinting technique:
>> search --fs_uuid ... -s root --hint hd0,1
>> then hd0,1 will be checked first and only on failure it will revert to
>> scanning


I assume, this --hint argument can be given multiple times, and while
searching their order is followed ???



regards,
--=20
bvk.chaitanya


