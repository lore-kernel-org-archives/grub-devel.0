Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HS6TJ-0004eL-1G
	for mharc-grub-devel@gnu.org; Fri, 16 Mar 2007 03:03:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HS6TG-0004XD-VW
	for grub-devel@gnu.org; Fri, 16 Mar 2007 03:03:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HS6TF-0004SQ-Fs
	for grub-devel@gnu.org; Fri, 16 Mar 2007 03:03:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HS6TF-0004S2-CC
	for grub-devel@gnu.org; Fri, 16 Mar 2007 02:03:25 -0500
Received: from an-out-0708.google.com ([209.85.132.245])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HS6S9-0007bT-Na
	for grub-devel@gnu.org; Fri, 16 Mar 2007 03:02:17 -0400
Received: by an-out-0708.google.com with SMTP id b8so433907ana
	for <grub-devel@gnu.org>; Fri, 16 Mar 2007 00:02:15 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=lyIA0JLkRSQzjct9hO7bDsKJN7Vjvja0ToouDFR7y4c7sowu337x6WjmLFufjpTpU6tnLhCmmdWvPcrLSmvHXX/x//dr9ETYf2JbO3aIuOYDNUVcIZ8CNIMzaurEBC2Wp8TIlks/d/V5ToOVRgTlU7NqYXVWGVTtj3fmxvcPZRM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=fpiP/ehmq6DeX5LurSe6YrhTafmgQOWRfeG8F9qNipTZD12Jq1/UQf8kQ0aZHBOQXPlc1CRJmYw2u17nJ2KxafJ4xbw3z17zYw5yfD5SXG7fU36dPCUta3vjsA6fYOZ5H6Ye2YMxKURJiU/x1pGMRQtWrd73nC/sEfSyRGQz4ao=
Received: by 10.100.197.15 with SMTP id u15mr1232178anf.1174028534893;
	Fri, 16 Mar 2007 00:02:14 -0700 (PDT)
Received: by 10.100.43.5 with HTTP; Fri, 16 Mar 2007 00:02:14 -0700 (PDT)
Message-ID: <9f50a7a00703160002rbadfb70m55120d7602cd0c96@mail.gmail.com>
Date: Fri, 16 Mar 2007 02:02:14 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: How to generate .mk files from .rmk file ?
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
X-List-Received-Date: Fri, 16 Mar 2007 07:03:27 -0000

Exactly how do you generate a .mk file from the .rmk files. What is
the ruby command line to do this?


