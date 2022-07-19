Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oDtOu-0001I6-U0
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2022 16:01:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48490)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brunoce@kolabnow.com>)
 id 1oDndK-0003Uj-9m
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:51:31 -0400
Received: from mx.kolabnow.com ([212.103.80.153]:60344)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brunoce@kolabnow.com>)
 id 1oDndH-0002pP-Nh
 for grub-devel@gnu.org; Tue, 19 Jul 2022 09:51:29 -0400
Received: from localhost (unknown [127.0.0.1])
 by mx.kolabnow.com (Postfix) with ESMTP id 57A0A4186D
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 15:51:19 +0200 (CEST)
Authentication-Results: ext-mx-out003.mykolab.com (amavisd-new);
 dkim=pass (4096-bit key) reason="pass (just generated, assumed good)"
 header.d=kolabnow.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kolabnow.com; h=
 message-id:subject:subject:date:date:mime-version:from:from
 :content-transfer-encoding:content-type:content-type:received
 :received:received; s=dkim20160331; t=1658238679; x=1660053080;
 bh=qGUXPr/kyOknuFE0wuJdYUMFpcBtfjhZxLuNsWC/ltM=; b=22l99/W/S9ll
 QBkdA88VyKyx/qtcMQDtLqJt6BB7SDRwc1lXaV47s9Z+drKXvui6IWONJMfoTiEM
 Vk/m1r2jiBmSeKKv4EFBw39rSwKYe71GMnwYN/hI0zdK6abKXCJc/+yvIfVNa6vR
 iP+oA56R2KwYeERBVhK5P6tQEGTWOuAIA5fXxQLnV+KAJomUOiQLj/FrIox6HQJY
 R3sdRQiwUDkF0shLoZy/+6m65YV4zl5yA0Af4RwNzXTAE1wAlzt/Gn833NsDa3bx
 r5+GF3DeVtp1dBN5WaFWcgtIO7MuU85QzcJwbokNGeOOGuAC6wTOEvXwSb0s+rts
 UpFiEnWQ1Hl9B3cXXI5ez3DAqjmKhpFowF1SUxxriT6jXqxBgfqG0DmaCzKGWjqV
 zSI+u9+dBs8EUb0APJo37FZJnbnL6GgI1ept/ZKUUkUHmZqLIg9wtcRs4m5FCQmo
 PpoOdZSLlg3D68UwMltrW/Dvv9ZRoEaSk3jkd0O/2Lr+GV4JfT3wJjIRQ/FT1NVq
 HcXu0Cnk8zmoPk9JVFfI9WAGOhlymHHDbA5N8kwRb+i71HkysKjXmYewqQZN1Mgg
 30BUoVQe0L/Stk4s3SCmd2ZLgjwBh9UMdGHlIIh0ZrNqhyszVonmWGJfALGesyhM
 Lm/e2T1KvHjq3gAExmT9XeCA1hbXxGM=
X-Virus-Scanned: amavisd-new at mykolab.com
X-Spam-Score: -1.898
Received: from mx.kolabnow.com ([127.0.0.1])
 by localhost (ext-mx-out003.mykolab.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id wJtayda3wHiw for <grub-devel@gnu.org>;
 Tue, 19 Jul 2022 15:51:19 +0200 (CEST)
Received: from int-mx001.mykolab.com (unknown [10.9.13.1])
 by mx.kolabnow.com (Postfix) with ESMTPS id 6319740EB9
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 15:51:01 +0200 (CEST)
Received: from ext-subm001.mykolab.com (unknown [10.9.6.1])
 by int-mx001.mykolab.com (Postfix) with ESMTPS id E67BE10466
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 15:50:58 +0200 (CEST)
Content-Type: multipart/alternative;
 boundary=Apple-Mail-714F33D5-CCCB-4F05-85C8-B76FEA01A196
Content-Transfer-Encoding: 7bit
From: Bruno <brunoce@kolabnow.com>
Mime-Version: 1.0 (1.0)
Date: Tue, 19 Jul 2022 14:50:42 +0100
Subject: Re: multiboot2 and module2 boot issues via GRUB2
Message-Id: <50CB0822-25C8-45DB-B48F-5F8D4F867328@kolabnow.com>
To: grub-devel@gnu.org
Received-SPF: pass client-ip=212.103.80.153; envelope-from=brunoce@kolabnow.com;
 helo=mx.kolabnow.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 MIME_QP_LONG_LINE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 19 Jul 2022 16:00:48 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jul 2022 13:51:31 -0000


--Apple-Mail-714F33D5-CCCB-4F05-85C8-B76FEA01A196
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello folks.

Thank you for this. I a incurring the same problem, can=E2=80=99t boot into X=
en.

Did anyone implement the grub2 patch? Is there any way around this?

I have posted it on stackexchange with more details and the config files:

https://unix.stackexchange.com/q/710400/375983



--Apple-Mail-714F33D5-CCCB-4F05-85C8-B76FEA01A196
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; charset=3D=
utf-8"></head><body dir=3D"auto">Hello folks.<div dir=3D"ltr"></div><div><br=
></div><div>Thank you for this. I a incurring the same problem, can=E2=80=99=
t boot into Xen.</div><div><br></div><div>Did anyone implement the grub2 pat=
ch? Is there any way around this?</div><div><br></div><div>I have posted it o=
n stackexchange with more details and the config files:</div><div><br></div>=
<div><a href=3D"https://unix.stackexchange.com/q/710400/375983">https://unix=
.stackexchange.com/q/710400/375983</a></div><div><br></div><div><br></div></=
body></html>=

--Apple-Mail-714F33D5-CCCB-4F05-85C8-B76FEA01A196--

