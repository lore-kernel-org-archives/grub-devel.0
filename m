Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JryTN-0001Zz-3w
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 12:51:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JryTK-0001Vl-Eg
	for grub-devel@gnu.org; Fri, 02 May 2008 12:50:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JryTI-0001TP-Pm
	for grub-devel@gnu.org; Fri, 02 May 2008 12:50:58 -0400
Received: from [199.232.76.173] (port=49080 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JryTI-0001T6-Kp
	for grub-devel@gnu.org; Fri, 02 May 2008 12:50:56 -0400
Received: from mta-out.inet.fi ([195.156.147.13] helo=kirsi2.rokki.sonera.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1JryTI-0003oZ-0v
	for grub-devel@gnu.org; Fri, 02 May 2008 12:50:56 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi2.rokki.sonera.fi (8.0.013.9)
	id 481B0A2500025AC4 for grub-devel@gnu.org;
	Fri, 2 May 2008 19:50:53 +0300
Message-ID: <481B4673.8060701@nic.fi>
Date: Fri, 02 May 2008 19:50:59 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200805021936.02614.alon.barlev@gmail.com>
In-Reply-To: <200805021936.02614.alon.barlev@gmail.com>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02 long
	command-lines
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
X-List-Received-Date: Fri, 02 May 2008 16:50:58 -0000

Alon Bar-Lev wrote:
> A draft patch is provided. I could not test it as grub-2 does not work =
in my VMWare (ATA) configuration.
> It enters rescue prompt and when I set root (hd0, 1) I get "error: unkn=
own device".
> I tried adding many modules (lspci for example) but not see any command=
 when typing help.

Hi Alon,

So when did vmware stop working? Can you tell me what you did try to do=20
to get it working? I have one vmware here handy so I could try it out.

Thanks,
Vesa J=E4=E4skel=E4inen


