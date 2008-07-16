Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ7fR-0002LG-T0
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 10:07:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ7fP-0002JX-Ns
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:07:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ7fN-0002Gh-PR
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:07:39 -0400
Received: from [199.232.76.173] (port=50731 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ7fN-0002GZ-IE
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:07:37 -0400
Received: from gv-out-0910.google.com ([216.239.58.189]:65442)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1KJ7fM-0003Tn-UU
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:07:37 -0400
Received: by gv-out-0910.google.com with SMTP id i36so1296369gve.17
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 07:07:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=21yy5H3+OrA6hrRpRMwF1RvdAJ0DA+UJuXS/QLABbaM=;
	b=YtejL/XHZj0Rz7y29Q4zrQP40XgombHviDRb4ZSxetmO4Q4sXgMfJxCLbrMunfCcnm
	pVmM0lvGgEOL3AUgkboR+5JpSm/y4Y1qsUg74puzs1352t0vYy1wtEmKJxDDZyx+QSmt
	wAH2yW6SVvqar1qpBUJKYW8nOG1y1C+b9k2ds=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=mZCuIXUSjFM0tvU7JshEtQp5Ph8Qt1/5kC4QO1zHPhkuFppulBPJrSXp6iAXsrt3NY
	m7iJwtK8iBzDP1cjIAKMHVlpKwcFLeVnB2iSyQXquzH1RECjLWo6DlLSd7wTX+3j1EbV
	d4FI3uf8PWSPNTG1cxVCva8E0DCd/4f2XVVBk=
Received: by 10.125.71.17 with SMTP id y17mr3911mkk.165.1216217254086;
	Wed, 16 Jul 2008 07:07:34 -0700 (PDT)
Received: by 10.125.108.13 with HTTP; Wed, 16 Jul 2008 07:07:34 -0700 (PDT)
Message-ID: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
Date: Wed, 16 Jul 2008 14:07:34 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: GRUB2 cannot mount correct NTFS-partition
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
X-List-Received-Date: Wed, 16 Jul 2008 14:07:40 -0000

Hi!
I get strange problem, using grub2-current (and last releases as well)
- ntfs partition cannot be mounted due to incorrect MFT size. After
grub_printf() debug i collect some data:
MFT_SIZE = 1968 (too big!) = cluster_per_mft (246) * spc (8)
It looks like incorrect value :( but i get the same result on number
of my ntfs partitions.
Partitions can be mounted in linux/windows without any problems.

What data should i collect to fully describe my problem?
Thanks!


