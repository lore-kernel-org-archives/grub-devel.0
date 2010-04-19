Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3pSJ-0001Sr-NG
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 07:47:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3pSG-0001Qz-3V
	for grub-devel@gnu.org; Mon, 19 Apr 2010 07:47:56 -0400
Received: from [140.186.70.92] (port=52267 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3pS8-0001Mz-Ou
	for grub-devel@gnu.org; Mon, 19 Apr 2010 07:47:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lars.curator@gmail.com>) id 1O3pS7-0000Kr-3A
	for grub-devel@gnu.org; Mon, 19 Apr 2010 07:47:48 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:59859)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lars.curator@gmail.com>) id 1O3pS6-0000K4-Lh
	for grub-devel@gnu.org; Mon, 19 Apr 2010 07:47:47 -0400
Received: by ewy6 with SMTP id 6so1410457ewy.32
	for <grub-devel@gnu.org>; Mon, 19 Apr 2010 04:47:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=+0F/VLAyZAeNOFIfnVHTA1iFuyyhxvDlj+NBIhwYyOg=;
	b=LQV1dAivaeSMGjOCzQ4msNJ3X7MRiy8cpNOjiH6p3kZ25pm6pC22RZTMRcKBFFw8OJ
	+iMgX46DDqntKT2ujkK3tyjsf5Sm+IDifCZG3kdQb3iur+VSAiMFBvJxSn6gWcn2s6s7
	UFdp1pp0nsoF/RU99QyzgSPTt9Tb1cYVUMshk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=l7CDWW5FU9yBDv8kgQnMeo0c3BUO4gbGzUnA9Uff1oTzeNwEkx+UukCixvOJ6oH1mU
	pqOwjL8kKER8Vgs/j8xLFXmWiUAROciriOlV19UTefZND3CSPxDKtMIIaxDelvhc7bOd
	D2I/C2+hkMaDy9Ngc5D9A/JIeV7mCA8KiqwsM=
Received: by 10.213.38.67 with SMTP id a3mr2667066ebe.92.1271677664422;
	Mon, 19 Apr 2010 04:47:44 -0700 (PDT)
Received: from [192.168.0.100] ([88.193.59.234])
	by mx.google.com with ESMTPS id 14sm3694250ewy.6.2010.04.19.04.47.43
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 19 Apr 2010 04:47:44 -0700 (PDT)
Message-ID: <4BCC42DF.1010000@gmail.com>
Date: Mon, 19 Apr 2010 14:47:43 +0300
From: Lars Nooden <lars.curator@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100415 Thunderbird/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Updating the The Linux Bootdisk HOWTO for Grub2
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
X-List-Received-Date: Mon, 19 Apr 2010 11:47:56 -0000

The Linux Bootdisk HOWTO could use a mention of grub2 even if only a 
pointer to documentation elsewhere:

	http://www.tldp.org/HOWTO/Bootdisk-HOWTO/


/Lars


