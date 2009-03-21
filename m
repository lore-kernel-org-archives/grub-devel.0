Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ll42D-0007S8-HS
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 12:26:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ll42A-0007QC-Et
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:26:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ll429-0007Og-8L
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:26:53 -0400
Received: from [199.232.76.173] (port=58723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ll429-0007Oa-4G
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:26:53 -0400
Received: from yx-out-1718.google.com ([74.125.44.153]:38408)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gary.meerschaert@gmail.com>) id 1Ll428-0004I0-QY
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:26:52 -0400
Received: by yx-out-1718.google.com with SMTP id 3so1023236yxi.66
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 09:26:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=wRaVDfwHXY/iDL8acEJKY/CNEnXsOpl/BygJ6nyP5d8=;
	b=Y4fR8CKLPgkzDUdOu6t+90sN8nE8IwCRhaDX89Zwfg/147uGv8XGTuT75xtOiLiOWZ
	9/akaUAlh5GYRY+0b3WT/b95uyTXWkqOnjjnPYs+v0ACnx5GRdgLmkcxX3b/uk3QJ5gS
	bV/Ri8iKlh2EAOUGWlgVf58+RiKxdNqRU68pw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=p2qNqMnu1o8N0WOrX+A9HD5nXaFNc2ZbAxq1QQBI8TYY1TaPui53g5xNGYHwQY0gj+
	LeHetAhX3f3Y80OJgUCNzrvpdGH/J02Bqv03xOr5XOpPnxtX6XNE7rO+euJaFMXd8E4z
	/gxDkYMY5d7z6bV5Y3AJPMAx32e4OKOu581T8=
Received: by 10.90.93.17 with SMTP id q17mr2908733agb.59.1237652811763;
	Sat, 21 Mar 2009 09:26:51 -0700 (PDT)
Received: from system4.localdomain
	(76-231-81-179.lightspeed.livnmi.sbcglobal.net [76.231.81.179])
	by mx.google.com with ESMTPS id 38sm5603830aga.29.2009.03.21.09.26.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 21 Mar 2009 09:26:51 -0700 (PDT)
Message-ID: <49C51549.3050200@gmail.com>
Date: Sat, 21 Mar 2009 12:26:49 -0400
From: "Rev. Mr. Gary Meerschaert" <gary.meerschaert@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-mkimage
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
X-List-Received-Date: Sat, 21 Mar 2009 16:26:55 -0000

I am getting an error from grub-mkimage. The error is:

grub-mkimage: error: diskboot.img is not one sector size

Does anyone know how I can get this fixed? I am a newbee with grub 
internals, and I don't have a clue as to ho to size the progam.

Thanks,

Gary Meerschaert


