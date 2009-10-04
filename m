Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuZQz-00064M-It
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 18:20:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuZQx-00064H-VT
	for grub-devel@gnu.org; Sun, 04 Oct 2009 18:20:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuZQw-000645-LF
	for grub-devel@gnu.org; Sun, 04 Oct 2009 18:20:02 -0400
Received: from [199.232.76.173] (port=53811 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuZQw-000642-GH
	for grub-devel@gnu.org; Sun, 04 Oct 2009 18:20:02 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:10048)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MuZQw-00042w-6x
	for grub-devel@gnu.org; Sun, 04 Oct 2009 18:20:02 -0400
Received: by fg-out-1718.google.com with SMTP id e21so321530fga.12
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 15:20:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=S6Eju3582gX6wz4WXrmC0Ai//gyZdfT9LqF7Q6mqXrA=;
	b=kmeXQMXQSDzhVggxaMAcDdF0ipe+LzxQF2lcdBt+jV3HJXR0/L9UNgmsieA+HotTnw
	eNYNFxlRdBCiHTy5WyDaWK4Nwb+vmUQkNVzKjCo2Z7GqiLeplwuMm+OvwkD3w3DocLy4
	GiJTF150xAKA+7h7Ub2r5p5xFNxOQHpGyLNo4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=EPURwdl2NdA1ZwfuAvuAfYGZHtwDzpXXYCKFJlbZjdxZQv7icXH5YNaSDXbOn4pnBU
	iulSnvJYv7cltvDQNPr9hUHpjDFBxmOMrVfj9aj+6wb5jwiu5eYTGRNxSaEh/hs2ki4e
	9x2DvnbybMaPNvtvgOoJbysVebt7GUm5sYFCs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.17 with SMTP id d17mr4450025fgh.46.1254694801227; Sun, 
	04 Oct 2009 15:20:01 -0700 (PDT)
In-Reply-To: <ca0f59980910041316j5fe482aej1e05ef1a154ee4f2@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
	<a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
	<ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
	<a5d587fb0910040422y1b05dac8xe33fd3f5697d209c@mail.gmail.com>
	<ca0f59980910040654j4beecb79hcaad85ef1f23df6b@mail.gmail.com>
	<2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
	<ca0f59980910040916x6b7dff4ewb0d7d46a0975a36a@mail.gmail.com>
	<ca0f59980910041305r5a5a7a37r34d67bdbcff3b1a@mail.gmail.com>
	<ca0f59980910041316j5fe482aej1e05ef1a154ee4f2@mail.gmail.com>
Date: Mon, 5 Oct 2009 00:20:01 +0200
X-Google-Sender-Auth: 6d0bdfdf628eb641
Message-ID: <a5d587fb0910041520p5de4c426k7261e9b91066702d@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 04 Oct 2009 22:20:04 -0000

Hello

I tried to get some borders into the previous demo but I got overlapping panels.

This should not happen because it is not supported. That's what the
layout manager is for.

Thanks

Michal


