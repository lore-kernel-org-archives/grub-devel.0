Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ns4D4-0001gT-L2
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2010 21:07:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ns4D2-0001ei-EB
	for grub-devel@gnu.org; Wed, 17 Mar 2010 21:07:36 -0400
Received: from [140.186.70.92] (port=50281 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ns4D1-0001db-7r
	for Grub-devel@gnu.org; Wed, 17 Mar 2010 21:07:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1Ns4Cz-0005gG-Kh
	for Grub-devel@gnu.org; Wed, 17 Mar 2010 21:07:35 -0400
Received: from mail-px0-f194.google.com ([209.85.216.194]:56073)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1Ns4Cz-0005g5-GM
	for Grub-devel@gnu.org; Wed, 17 Mar 2010 21:07:33 -0400
Received: by pxi32 with SMTP id 32so1257957pxi.1
	for <Grub-devel@gnu.org>; Wed, 17 Mar 2010 18:07:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type;
	bh=i63thMNGkpEOu8PbAvfc8zfzePzVjNfV5SM7tLRo50M=;
	b=vZCayUds+WTPayd4deseJX0Q0r7sIG1To3I+8csQz/z5y0yPLy4VnG4uKmRxEJzslS
	vxcksRlW+OXjZhWjQCUKBqOEdatiZaEJpcUjXnUwWciQbA9GFqvojWWrhtxqWGK3iSI0
	FAlOVX3OSfv/dyENhN+bgZdpg2cHsy9CyLOsw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=s9YtfdS69oQ5bstimJ1Ys22hDzRInmZnL6R7uKdzOueKAYK000ZzBrHAzDymt9F5Tt
	qXEU19p5ouZ/aAdQQ8SG7sU+L4GTQznxG89IFtxjAOLP4KkI2dRqnNl0Hb83cnVKkLPD
	hGvzORfUO5n+Ano7Y5fg08wKQkJpyOcWVYbA8=
MIME-Version: 1.0
Received: by 10.143.24.15 with SMTP id b15mr947823wfj.41.1268874451107; Wed, 
	17 Mar 2010 18:07:31 -0700 (PDT)
From: Fam Zheng <famcool@gmail.com>
Date: Thu, 18 Mar 2010 09:07:11 +0800
Message-ID: <81ad598c1003171807m5aaae29bhc5abc3d9e3e80637@mail.gmail.com>
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636e0ac62ec3fc7048208dad3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Minix subpartition support.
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
X-List-Received-Date: Thu, 18 Mar 2010 01:07:36 -0000

--001636e0ac62ec3fc7048208dad3
Content-Type: text/plain; charset=ISO-8859-1

Hi,

As I'm trying around minix.mod, I found that if a partition is made with
LINUX mkfs.minix, it's well supported by GRUB and can be recognized when
root (hdX,Y).

But when it comes to the partition minix is installed in, GRUB can't
recognize any more,
I think the reason is in this case the partition is subpartition'ed into
three. Then how can I access the files in those subpartitions, do I have to
modify the minix module?

-- 
Best Regards!

Fam

--001636e0ac62ec3fc7048208dad3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>As I&#39;m trying around minix.mod, I found that if =
a partition is made with LINUX mkfs.minix, it&#39;s well supported by GRUB =
and can be recognized when root (hdX,Y).</div><div><br></div><div>But when =
it comes to the partition minix is installed in, GRUB can&#39;t recognize a=
ny more,</div>

<div>I think the reason is in this case the partition is subpartition&#39;e=
d into three. Then how can I access the files in those subpartitions, do I =
have to modify the minix module?</div><div><div><br>-- <br>Best Regards!</d=
iv>

<div><br></div><div>Fam<br><br>
</div></div>

--001636e0ac62ec3fc7048208dad3--


