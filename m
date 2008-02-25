Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTddl-0007oQ-Qe
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 08:45:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTddj-0007o9-Se
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:45:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTddj-0007nt-HO
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:45:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTddj-0007nq-CS
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:45:07 -0500
Received: from ag-out-0708.google.com ([72.14.246.251])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1JTddj-00077f-0G
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:45:07 -0500
Received: by ag-out-0708.google.com with SMTP id 23so4530405agd.6
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 05:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=kUzG9LD8GWWP22DNDOwGsrWZ/mOSxXj/oxyI78wcSzA=;
	b=fEkQHB+yj2WqYCllSR/JVPYOcyM5aDbLQKSmTDa1s0h3Vjw9p00UjA2eFKnMmw/5anhztPyzERkUagDQUTF4Rsm8xs1vD7sGKb6SVbz/E7ldholxrFlRt+Mt7DhN40CElF0IrJT8POhimfuiaScdTF11XEIk06ktRkPnT6iC8GM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=lcp4kFttx37sfKBQpyjdG3i3J1hj25xbGTTyUZLPeG3wQcqsDnrE+wIlq4ufmGcHq4QnmnYHA9wPJPEh5knVpi2sd26rRcMvn85zyrN9b1h04flAHS/CiiQCGkCbsLUhmXXz+XVFomoxz4LxpNb1bgo0Tj6ka4jTYcrN/0BzGnQ=
Received: by 10.142.77.11 with SMTP id z11mr2237399wfa.98.1203947103445;
	Mon, 25 Feb 2008 05:45:03 -0800 (PST)
Received: by 10.142.212.4 with HTTP; Mon, 25 Feb 2008 05:45:03 -0800 (PST)
Message-ID: <511f47f50802250545v250797bdm8d2b6f8bc0d90ece@mail.gmail.com>
Date: Mon, 25 Feb 2008 19:15:03 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Mon, 25 Feb 2008 13:45:08 -0000

Hi all,
          I'm using grub 1.96+20080203-1ubuntu1 . Now in the directory
/usr/share/images/desktop-base/ there are quite few images which are
there. While some of the images work some didn't . Especially the
.jpg/,jpeg files. (I don't remember which extension it was for I'm on
a different machine atm. )
          Another thing can one have any stuff from deviantart.com or
openclipart.org which is .png & has the required resolution or not? I
just have to add it to the path & that's it or something else also has
to be done?
-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


