Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYSEm-000340-Mj
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 14:58:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYSEk-00032V-UF
	for grub-devel@gnu.org; Fri, 13 Oct 2006 14:58:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYSEh-0002yY-6y
	for grub-devel@gnu.org; Fri, 13 Oct 2006 14:58:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYSEh-0002yL-0s
	for grub-devel@gnu.org; Fri, 13 Oct 2006 14:58:23 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYSNC-0004KH-0m
	for grub-devel@gnu.org; Fri, 13 Oct 2006 15:07:10 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DFEA13CC46ABF
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 23:29:31 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B71043CC46ABD
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 23:29:31 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 13 Oct 2006 20:58:20 +0200
User-Agent: KMail/1.8.2
References: <4526AB95.7020004@ssa.crane.navy.mil>
In-Reply-To: <4526AB95.7020004@ssa.crane.navy.mil>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200610132058.20467.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.501472, version=0.17.2
Subject: Re: grub and DiskOnChip devices.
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
X-List-Received-Date: Fri, 13 Oct 2006 18:58:27 -0000

On Friday 06 October 2006 21:16, Todd Denniston wrote:
> when I looked through the notes in the source and the grub2 (and grub)
> website I did not see anything indicating that either of the current
> unpatched releases of grub could work with a DiskOnChip flash device.

I do not think it works.

> This was a little surprising considering there have been supposedly working
> patches[1] since November 2003. Did I miss something?

The patch is for GRUB Legacy but not for GRUB 2.

> It looks like Okuji believed at one time[2] ilgiz had not gotten the
> assignment forms done, but ilgiz later[3] indicated ilgiz had gotten the
> forms in and had received FSF confirmation. Also dwmw2 indicated[4] his
> assignment forms were in for his changes.

Not only I believed it, but also it was the truth. He hadn't sent the paper 
for more than 2 years, and when he did, it was too late, since GRUB Legacy 
was feature-frozen then.

> Are there other reasons that the patches never got included in grub?

No.

> Is there any reason other than the assignment forms, that the concepts (and
> hopefully _some_ of the working code) from the patches can't be
> incorporated into grub2?

It's possible, but the code base is so different, and so somebody must make 
effort. If you do, I would be happy to incorporate it.

Okuji


