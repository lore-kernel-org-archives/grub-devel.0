Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXYyj-00016Q-Vs
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 06:44:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXYyg-000157-Jm
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:44:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXYye-00014f-Py
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:44:01 -0500
Received: from [199.232.76.173] (port=53845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXYye-00014a-H9
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:44:00 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:1868)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NXYyd-0005mi-Ph
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:44:00 -0500
Received: by fg-out-1718.google.com with SMTP id 19so692754fgg.12
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 03:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=EdHAVg0b1WS8xjvGV43TORmL1RxP3pL4rQkN2JFr/Ac=;
	b=mqOkM0+/Lfb2ARl+nP12oo1zi5eX8yETKYTF01Rp3/yeqhWL5bflPefP+adWOXXZQd
	bueUeaWR2S33KzWngq+YP4rEJfJEK11tlyseZTmE9bQ4nME1wSDzZD5x8agJuiAsu+Un
	2QOFkvFcw75+RnQGLjaZ7vuVhqorXl8WDagT0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=jTcsxp4la0CLrF+6ZHtpTZFEI0bbJR6zpVAR1uGdqK+ZH9uSJeI+JkRteCLD3vtai+
	1ILsVicT1qTNVjD995A0D4Oynv9BKtvQiU8NZZxn906nSvRjLipUKGzu3Kf2PRDKjHNb
	rPOvNMsRTFgPozAys4oUJKme2PGp1suoE+Rfw=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.192.70 with SMTP id d6mr962577hbi.71.1263987838070; Wed, 
	20 Jan 2010 03:43:58 -0800 (PST)
In-Reply-To: <4B4F305D.3080200@gmail.com>
References: <4B4F305D.3080200@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 20 Jan 2010 12:43:38 +0100
X-Google-Sender-Auth: 6c574a9f43e07148
Message-ID: <a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiboot video support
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
X-List-Received-Date: Wed, 20 Jan 2010 11:44:03 -0000

Shouldn't the structure also include the framebuffer orientation?

If framebuffer transform support is included in grub it would be good
to pass the orientation the user specified for grub graphics output to
the OS so that the OS console output is displayed the same way
automatically.

Thanks

Michal


