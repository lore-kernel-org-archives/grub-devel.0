Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAecV-00047H-1S
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2020 15:28:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42456)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kAecP-00042G-CW
 for grub-devel@gnu.org; Tue, 25 Aug 2020 15:28:29 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d]:33690)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kAecN-00074M-Li
 for grub-devel@gnu.org; Tue, 25 Aug 2020 15:28:29 -0400
Received: by mail-ed1-x52d.google.com with SMTP id w14so11769161eds.0
 for <grub-devel@gnu.org>; Tue, 25 Aug 2020 12:28:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=XGOdCv4evvFJQq9XeqZvwSYL4Zh8viE2/i4QY57fAdo=;
 b=Y/QsickAezI/LTYvp1qABrsOKLTOGGLRzoLgofnO1gRsQPHjWAQJko3Jfvyfe7tot+
 OlHNntMjKfOPg4rDKRbFG4xCPRH9cv8veWWULslI8Dh/OYMTlZISOQOwZhNcTVPoIPyO
 dPMKFjjvTAuZ95M3/de5WAtjLfDVOyNdP10C3f2DRSeLzPz6l/pSw5rT399Y/CsiPL1Y
 Y6T1LQI1SQBFANghaDA5O+k2ApujghOU7lX78phLBSOmhcqYAf+3EywpXUHuJSKCT1kV
 5+q9o1fSrXR9JBu0QScjSOMq6Iivb3AsTeq2Vzz6nLI9BaNGBXdktlaNcXuU0O905/h4
 gZrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=XGOdCv4evvFJQq9XeqZvwSYL4Zh8viE2/i4QY57fAdo=;
 b=ZYBIrsUFHljHuWMkvXuwaxwUWRu24owYVnpMsYPH3hyjaG9+Wj/IITLN5ngz0kiVTH
 hQ+PQ4t6sIMtVInmbKCcbmnQhnyP5gSj9lUqsxyZD1sNly5zozfSEMWz/ANWPO31PMJJ
 7o2IVF9h+8a8js/8zrKESctbIfOMdA0KeTwgQqR9+GlUWi6S8adBRMCOX79oIXrBMbmI
 r6kplS7dP2vPWqPE2YtP4YSyndHa9BLH61k9Gt/tfuODJ5UswiFrC5nYAUJYhEAVUaXp
 VzZkP+vW136zUprb8npGcoJDlOct/yGjf5su4X0XUNwqNtQ6KB3U3frLcP8xcDff90LC
 UJGQ==
X-Gm-Message-State: AOAM532vSytSoIqzNdwEdxgoIwNzkHOV9gUrThwQUofx1nk2fEYNOvYf
 zfG2dzeiLJyXwaPUYDI2e2V/I/kEsMki7NLrvZ0Sia9q
X-Google-Smtp-Source: ABdhPJzLpmSqnZ171u/xn4YgHRiTYWfpDsrDhbfDsWyWCZSVAiL0km8hc9guJjw2h23xGEGBqkQDy0+F5mpkFvoUxVQ=
X-Received: by 2002:aa7:cdd2:: with SMTP id h18mr11943695edw.387.1598383704824; 
 Tue, 25 Aug 2020 12:28:24 -0700 (PDT)
MIME-Version: 1.0
References: <CAH+o_DZOE=-Nbu8hE4b6Yv2-FvQ5LbQ4RkkbwkN4ivK8eGkyXA@mail.gmail.com>
In-Reply-To: <CAH+o_DZOE=-Nbu8hE4b6Yv2-FvQ5LbQ4RkkbwkN4ivK8eGkyXA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 25 Aug 2020 21:28:13 +0200
Message-ID: <CAEaD8JNghwZBRM-_kSOOoJWYwgSuqvzNNqMmZ3ANFxmQFub+Cw@mail.gmail.com>
Subject: Re: Usb device detection in grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000f0dfc905adb8b4d7"
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52d.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Aug 2020 19:28:29 -0000

--000000000000f0dfc905adb8b4d7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You need to insmod the usb controller driver

=D0=B2=D1=82, 25 =D0=B0=D0=B2=D0=B3. 2020 =D0=B3., 18:06 Arindam Khan <arin=
damkhan2003@gmail.com>:

> Hi,
>
>    I am working on a custom STM32 board and have configured the board's
> USB OTG as a serial modem device. In Linux, it is getting detected as a
> "/dev/ttyACM" and all read and write is working fine. However, when I loa=
d
> the "usbtest" module of grub and run it with the "usb" command, it does n=
ot
> show any USB devices. Is it possible to iterate over all usb devices
> attached in a machine in GRUB?
>
> kindly help.
>
> --
> with regards,
> Arindam
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f0dfc905adb8b4d7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">You need to insmod the usb controller driver</div><br><di=
v class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=D0=B2=D1=82,=
 25 =D0=B0=D0=B2=D0=B3. 2020 =D0=B3., 18:06 Arindam Khan &lt;<a href=3D"mai=
lto:arindamkhan2003@gmail.com">arindamkhan2003@gmail.com</a>&gt;:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div dir=3D"ltr">Hi,<div><br></div><div>=C2=
=A0 =C2=A0I am working on a custom STM32 board and have configured the boar=
d&#39;s USB OTG as a serial modem device. In Linux, it is getting detected =
as a &quot;/dev/ttyACM&quot; and all read and write is working fine.  Howev=
er, when I load the &quot;usbtest&quot; module of grub and run it with the =
&quot;usb&quot; command, it does not show any USB devices. Is it possible t=
o iterate over all usb devices attached in a machine in GRUB?=C2=A0</div><d=
iv><br></div><div>kindly help.<br clear=3D"all"><div><br></div>-- <br><div =
dir=3D"ltr" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div>with r=
egards,</div><div>Arindam<br><br></div></div></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000f0dfc905adb8b4d7--

