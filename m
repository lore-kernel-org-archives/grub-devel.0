Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IsDzw-00039g-Uq
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2007 03:53:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IsDzv-00037n-SE
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:53:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IsDzu-000359-B0
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:53:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IsDzt-00034r-VJ
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:53:22 -0500
Received: from rv-out-0910.google.com ([209.85.198.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1IsDzt-0006jw-Aq
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:53:21 -0500
Received: by rv-out-0910.google.com with SMTP id c27so96604rvf
	for <grub-devel@gnu.org>; Wed, 14 Nov 2007 00:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=BMq5AfsPGhcD/JJOpjYvI6gLPtGg1a+B8gK83l1kxas=;
	b=i4DKdvHTo7/0yDfmbMWdQk4q9H+pF9IfbOIVQtiRjzO5yxXaC9zK1ICkQcvSuR3ZkhCxpf3B6FhgHBjdKqyBK+EcV5ppIuCLfStbrloQaRGASAxK0NOB23BvDKqBrO9/2CreOdicht69AcnsXaApL2WhMubMnnb0SNF3aVgWzi8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=VSsvijIvXEIdIA+vtU2KQ/V6dkegf+d28vEHFYIqsakJVJtyPUnrSj2FN71pguddPu/NqZVqpoCssCVvtugJHwc1nEd+/tQjAx3wVjmb4IyNj2Rh+lqtbR7BaISQhw2KX3Dk/x+hbtq2L6UdPjaBAyAoe6ZO2hek2MAucLeLkGM=
Received: by 10.141.5.3 with SMTP id h3mr3324609rvi.1195030400352;
	Wed, 14 Nov 2007 00:53:20 -0800 (PST)
Received: by 10.140.191.10 with HTTP; Wed, 14 Nov 2007 00:53:20 -0800 (PST)
Message-ID: <94a0ccbc0711140053n265d2537nc7f414ad9f4a9a75@mail.gmail.com>
Date: Wed, 14 Nov 2007 11:53:20 +0300
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_2432_22213515.1195030400332"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: FS: write ability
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
X-List-Received-Date: Wed, 14 Nov 2007 08:53:24 -0000

------=_Part_2432_22213515.1195030400332
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I'm going to code new grub2 mechanism to provide not only read, but write
ability to grub loader. First of all i need such feature for ext2/3 FS, but
i think it'll be great to enlarge it to all supported FS.
If anybody can help with some code or recommend interesting approach - feel
free to tell me

Thanks!

------=_Part_2432_22213515.1195030400332
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I&#39;m going to code new grub2 mechanism to provide not only read, but write ability to grub loader. First of all i need such feature for ext2/3 FS, but i think it&#39;ll be great to enlarge it to all supported FS.<br>If anybody can help with some code or recommend interesting approach - feel free to tell me
<br><br>Thanks!<br>

------=_Part_2432_22213515.1195030400332--


