Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJ9lZ-00046N-Q5
	for mharc-grub-devel@gnu.org; Sat, 03 Jan 2009 11:54:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJ9lY-00046C-86
	for grub-devel@gnu.org; Sat, 03 Jan 2009 11:54:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJ9lW-000460-Ik
	for grub-devel@gnu.org; Sat, 03 Jan 2009 11:54:23 -0500
Received: from [199.232.76.173] (port=43649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJ9lW-00045x-Fv
	for grub-devel@gnu.org; Sat, 03 Jan 2009 11:54:22 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:35013 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LJ9lV-0002SA-Ve
	for grub-devel@gnu.org; Sat, 03 Jan 2009 11:54:22 -0500
Received: from [192.168.1.102] (84.248.105.254) by jenni2.inet.fi (8.5.014)
	id 48FC5A88034543C0 for grub-devel@gnu.org;
	Sat, 3 Jan 2009 18:54:17 +0200
Message-ID: <495F9833.50108@nic.fi>
Date: Sat, 03 Jan 2009 18:54:11 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080901092753.3918cf73@gamma.lan>	<20081004214640.5ab21f53@gibibit.com>
	<48E87FB9.8070603@nic.fi>	<20081030121106.4efffecc@gibibit.com>	<20081030205736.7e080a5e@gibibit.com>
	<493ADE06.7080001@nic.fi>	<20081222091443.7280e623@gibibit.com>
	<49513053.20207@nic.fi>	<20081223171711.15128818@gibibit.com>
	<4956C98F.3030006@nic.fi>	<9f50a7a00901021444j486addd5he087dd8896afdf87@mail.gmail.com>
	<20090103084552.39b4312e@gibibit.com>
In-Reply-To: <20090103084552.39b4312e@gibibit.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Sat, 03 Jan 2009 16:54:24 -0000

Colin D Bennett wrote:
> On Fri, 2 Jan 2009 16:44:49 -0600
> "Jerone Young" <jerone@gmail.com> wrote:
> 
>> I just paid attention to this (sorry). So everything seems fine. But
>> the dependency on  a proprietary java stack  to generate fonts isn't
>> good. Does it happen to work with gcc java ?
> 
> The font tool does work with gcj (gcc's Java compiler).  I just had to
> make a trivial change (see attached) since gcj 4.3.2 does not yet
> implement the String(byte[], Charset) constructor.

Please feel free to make a commit with it. Just add Changelog entry.




