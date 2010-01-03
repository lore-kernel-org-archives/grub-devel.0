Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NRTQX-0000Bu-6w
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2010 11:35:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NRTQU-00009l-La
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:35:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NRTQP-00006u-Qz
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:35:33 -0500
Received: from [199.232.76.173] (port=46002 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NRTQP-00006l-Et
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:35:29 -0500
Received: from nereid.marlboro.edu ([206.192.68.76]:33348)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NRTQP-0005Pm-7A
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:35:29 -0500
Received: from [192.168.1.102] (71-10-224-192.dhcp.oxfr.ma.charter.com
	[71.10.224.192]) (Authenticated sender: idupree)
	by nereid.marlboro.edu (Postfix) with ESMTPSA id 4A22723407E;
	Sun,  3 Jan 2010 11:35:10 -0500 (EST)
Message-ID: <4B40C73D.2010503@isaac.cedarswampstudios.org>
Date: Sun, 03 Jan 2010 11:35:09 -0500
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d7ead6de0909010837k285d1a88tdee3d999d3cd57e2@mail.gmail.com>	<20091224222923.GW12122@thorin>
	<4B389F6E.70902@gmail.com>	<20100101113010.GA3692@thorin>
	<4B3F8FC0.3040004@gmail.com> <20100103161352.GA27698@thorin>
In-Reply-To: <20100103161352.GA27698@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 4A22723407E.A1F0F
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-1.211,
	required 5.5, autolearn=disabled, ALL_TRUSTED -1.80, BAYES_00 -2.60,
	FH_DATE_PAST_20XX 3.19)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1263141312.44784@1NjABh8HQOvyBvu195grTw
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Multiboot ammendment: non-VBE video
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
X-List-Received-Date: Sun, 03 Jan 2010 16:35:35 -0000

Robert Millan wrote:
>> In this case color_info is defined as following:
> 
> I'd appreciate if a native English speaker confirms this, but I believe
> this should say "as follows" (same for the other instances of this
> construct).

"as follows" reads naturally to me, as a native speaker (also checked: 
online dictionaries mention the phrase "as follows" without saying it's 
specific to my area -- northeast U.S. -- so I think it's right to use)

>> +@samp{framebuffer_palette_addr} contains address of array of @samp{framebuffer_palette_num_colors} following structures:
> 
> There seems to be some word missing here.

"the following structures"?
"as follows" would also work well if "structures" isn't an important 
word to keep?
wait, it's like saying "array of 3 following structures", each of the 
same type. hmm. "@samp{framebuffer_palette_num_colors} structures as 
follows"?

-Isaac


