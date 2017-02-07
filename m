Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cawtT-0007jt-Ln
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 22:56:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1cawtR-0007iW-GD
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:56:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1cawtQ-0004Nd-HD
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:56:37 -0500
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:35084)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jonmccune@google.com>)
	id 1cawtQ-0004NG-9y
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:56:36 -0500
Received: by mail-yw0-x22b.google.com with SMTP id l19so60265302ywc.2
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 19:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=izPHnOLYTaPW+RI3mVJBQvpiN9wiB237qGlWeGEDiUU=;
	b=UFQRpwJQLbQU4bk3uuSBUOjWXlD42GlpBFO/51X+ygzxoF7RKNev34B5vL9Cljr7Yd
	wlrAHh/H35NVUFow16ioWh035Mu93N0clJ4kyYA4l+2/EykmYtbAsKivq07ss7kLAO1x
	Ep855mBbxHBQUsgCHh/HFViZmvqVnBiHD0qEtsxK6taHqflxKVc6Uk1raCy7vV8qMdEL
	jAKGxwMb5D9xeyc4ESxAE4Hv33z+Y8kRt0t2eLwW/auVFBnNLQ5pYVrr9hhTo7pmgbXw
	VGwpXJC17MJwvJ1ho9Zg3HAUvETza6fRKhQg8/olsoMkEVs9JpoG0oMKbg2fI3Hf4CnM
	+FbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=izPHnOLYTaPW+RI3mVJBQvpiN9wiB237qGlWeGEDiUU=;
	b=Ds/X2WuRyw4tzFBZU1dQuFH/7DMR8fczpZCJfHOf7Zeh2yLxZAYuuzGkHxqADVn657
	0C3onGzTo1Bz3HaYO00wF9HOWFi0ccXoP15m0KHfzZdvIpsEYGEDQm7rSeBSUMjHYkCd
	GxEieD4n+ieMseETZgF2M0K4eFbPqZzV44pPA79pz/j7ODb4fPX78ykI9HWdNyejtLLL
	97ErrcNZuJ1EX1rxt2roxepPnBsmypkd5Q9668rrEwE0Z33xi67ffpaze3hnqGo5pYeh
	qluXN1Pr7ywbV8FvoRiCMFo8/8eQ9YqKU/vr3GpIF+U95T+ubxBqgey59+ES9h+OM9NT
	3/4w==
X-Gm-Message-State: AIkVDXJheurRfI2o349TUyiMfdOUDuCWyPZqy17UC0fMWCE71SZPDUvtQpUF1cPwEnZgWTobpyZ6tkjWVAbS9svK
X-Received: by 10.129.207.4 with SMTP id u4mr10885129ywi.12.1486439795133;
	Mon, 06 Feb 2017 19:56:35 -0800 (PST)
MIME-Version: 1.0
Received: by 10.37.208.70 with HTTP; Mon, 6 Feb 2017 19:56:34 -0800 (PST)
In-Reply-To: <20170206220459.GA15789@srcf.ucam.org>
References: <CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
	<CADtfRCWQiUNaPYRZU2izOvMvfE1DnSBQb6e03XieSeYF-k=JJA@mail.gmail.com>
	<20170206220459.GA15789@srcf.ucam.org>
From: Jon McCune <jonmccune@google.com>
Date: Mon, 6 Feb 2017 19:56:34 -0800
Message-ID: <CADtfRCW-YGiEhUX30c0Z=f92izr3GNP=6dNnWKeKHp9KARXw0A@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
	micalg=sha-256; boundary="94eb2c1a1358fcf4ec0547e8bb8c"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 07 Feb 2017 03:56:38 -0000

--94eb2c1a1358fcf4ec0547e8bb8c
Content-Type: multipart/alternative; boundary=94eb2c1a1358f8830a0547e8bba9

--94eb2c1a1358f8830a0547e8bba9
Content-Type: text/plain; charset=UTF-8

On Mon, Feb 6, 2017 at 2:04 PM, Matthew Garrett <mjg59@srcf.ucam.org> wrote:

> On Mon, Feb 06, 2017 at 09:53:57AM -0800, Jon McCune wrote:
>
> > I'm not sure about measuring the commands that GRUB runs. GRUB's config
> > file is a shell-like language, and measuring that file should give a
> pretty
> > good indication of its behavior. In the grey area between "what is code?"
> > and "what is data?", making the case that grub.cfg is code seems
> feasible,
> > which greatly simplifies the work of whatever verifies attestations or
> > binds/seals data. Although, implementations for these two don't really
> seem
> > to be in conflict so maybe GRUB could be configured one way or the other.
>
> I'm concerned that the language gives enough flexibility that we don't
> know that for sure - for instance, if a regularly used command is
> vulnerable to a buffer overflow, there's no way to determine whether
> that occurred. Measuring each command before it's executed gives us some
> further assurance in that respect.


This is a good point. I'd still like to express a preference that it be
optional.


> Calculating the expected values is
> still pretty easy, and if they're logged then you can have a regex-based
> engine for remote validation.
>
>
Thanks,
-Jon

--94eb2c1a1358f8830a0547e8bba9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Feb 6, 2017 at 2:04 PM, Matthew Garrett <span dir=3D"ltr">&lt;<a href=
=3D"mailto:mjg59@srcf.ucam.org" target=3D"_blank">mjg59@srcf.ucam.org</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D"">On Mon,=
 Feb 06, 2017 at 09:53:57AM -0800, Jon McCune wrote:<br>
<br>
&gt; I&#39;m not sure about measuring the commands that GRUB runs. GRUB&#39=
;s config<br>
&gt; file is a shell-like language, and measuring that file should give a p=
retty<br>
&gt; good indication of its behavior. In the grey area between &quot;what i=
s code?&quot;<br>
&gt; and &quot;what is data?&quot;, making the case that grub.cfg is code s=
eems feasible,<br>
&gt; which greatly simplifies the work of whatever verifies attestations or=
<br>
&gt; binds/seals data. Although, implementations for these two don&#39;t re=
ally seem<br>
&gt; to be in conflict so maybe GRUB could be configured one way or the oth=
er.<br>
<br>
</span>I&#39;m concerned that the language gives enough flexibility that we=
 don&#39;t<br>
know that for sure - for instance, if a regularly used command is<br>
vulnerable to a buffer overflow, there&#39;s no way to determine whether<br=
>
that occurred. Measuring each command before it&#39;s executed gives us som=
e<br>
further assurance in that respect. </blockquote><div><br></div><div>This is=
 a good point. I&#39;d still like to express a preference that it be option=
al.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Calculating the ex=
pected values is<br>
still pretty easy, and if they&#39;re logged then you can have a regex-base=
d<br>
engine for remote validation.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br></div></div></blockquote><div><=
br></div><div>Thanks,</div><div>-Jon</div><div>=C2=A0</div></div></div></di=
v>

--94eb2c1a1358f8830a0547e8bba9--

--94eb2c1a1358fcf4ec0547e8bb8c
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIS7QYJKoZIhvcNAQcCoIIS3jCCEtoCAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghBTMIIEXDCCA0SgAwIBAgIOSBtqDm4P/739RPqw/wcwDQYJKoZIhvcNAQELBQAwZDELMAkGA1UE
BhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExOjA4BgNVBAMTMUdsb2JhbFNpZ24gUGVy
c29uYWxTaWduIFBhcnRuZXJzIENBIC0gU0hBMjU2IC0gRzIwHhcNMTYwNjE1MDAwMDAwWhcNMjEw
NjE1MDAwMDAwWjBMMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEiMCAG
A1UEAxMZR2xvYmFsU2lnbiBIViBTL01JTUUgQ0EgMTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCC
AQoCggEBALR23lKtjlZW/17kthzYcMHHKFgywfc4vLIjfq42NmMWbXkNUabIgS8KX4PnIFsTlD6F
GO2fqnsTygvYPFBSMX4OCFtJXoikP2CQlEvO7WooyE94tqmqD+w0YtyP2IB5j4KvOIeNv1Gbnnes
BIUWLFxs1ERvYDhmk+OrvW7Vd8ZfpRJj71Rb+QQsUpkyTySaqALXnyztTDp1L5d1bABJN/bJbEU3
Hf5FLrANmognIu+Npty6GrA6p3yKELzTsilOFmYNWg7L838NS2JbFOndl+ce89gM36CW7vyhszi6
6LqqzJL8MsmkP53GGhf11YMP9EkmawYouMDP/PwQYhIiUO0CAwEAAaOCASIwggEeMA4GA1UdDwEB
/wQEAwIBBjAdBgNVHSUEFjAUBggrBgEFBQcDAgYIKwYBBQUHAwQwEgYDVR0TAQH/BAgwBgEB/wIB
ADAdBgNVHQ4EFgQUyzgSsMeZwHiSjLMhleb0JmLA4D8wHwYDVR0jBBgwFoAUJiSSix/TRK+xsBtt
r+500ox4AAMwSwYDVR0fBEQwQjBAoD6gPIY6aHR0cDovL2NybC5nbG9iYWxzaWduLmNvbS9ncy9n
c3BlcnNvbmFsc2lnbnB0bnJzc2hhMmcyLmNybDBMBgNVHSAERTBDMEEGCSsGAQQBoDIBKDA0MDIG
CCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzANBgkqhkiG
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
QAYIKwYBBQUHMAKGNGh0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzaHZzbWlt
ZWNhMS5jcnQwHQYDVR0OBBYEFND8Cuh052IjkwGMY3xRbifTJ4bSMB8GA1UdIwQYMBaAFMs4ErDH
mcB4koyzIZXm9CZiwOA/MEwGA1UdIARFMEMwQQYJKwYBBAGgMgEoMDQwMgYIKwYBBQUHAgEWJmh0
dHBzOi8vd3d3Lmdsb2JhbHNpZ24uY29tL3JlcG9zaXRvcnkvMDsGA1UdHwQ0MDIwMKAuoCyGKmh0
dHA6Ly9jcmwuZ2xvYmFsc2lnbi5jb20vZ3NodnNtaW1lY2ExLmNybDAOBgNVHQ8BAf8EBAMCBaAw
HQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwMEMA0GCSqGSIb3DQEBCwUAA4IBAQCVup5jbFsC
hjHXWuz2cFB7ytX5LvM+NzEIcj4hGmAgBp3vrayR1LKkml5grjr+P6w+5HKFLIXrrL9X9X9sGDeP
imhbWnm6d/h4BM7rx/ynSyfckpbvkSxEG6HXQGuYXrd34yU2RcL3EuCjgbZXLmMJb9lSwDAWlqmv
VVWDYO6WrA/tN+4xRYm2uBP37vYtx2kB4RRdHU6I4XLj+VBMRRI+OLAB5oseCH/ZfnMrdHhVjA7M
CUpa8o5l2btl07Np6OUuh1lOPLORtIn3+EFvBbk7a30vElQc5ZKFaT6dyENrX+CTxNYlSITNgWWI
xivreJTNvjQ02hTNLil+WCd0FhwRMYICXjCCAloCAQEwXDBMMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEiMCAGA1UEAxMZR2xvYmFsU2lnbiBIViBTL01JTUUgQ0EgMQIM
RvtLMEBKnbA6jMz0MA0GCWCGSAFlAwQCAQUAoIHUMC8GCSqGSIb3DQEJBDEiBCAF2+FstGOSx5UB
ApWJdDIvbffKFc2/7SweuaO3JtxrEjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3
DQEJBTEPFw0xNzAyMDcwMzU2MzVaMGkGCSqGSIb3DQEJDzFcMFowCwYJYIZIAWUDBAEqMAsGCWCG
SAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEKMAsGCSqGSIb3DQEB
BzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAhq/QYJBnxk4cULR/hcYsS/qMSP2bJYqD
ehRtPv2SZj0h2a16yC7XWQd+mBDLQ0CYRjNfxBBPhJYY/3Wf13dfdepKC7WMb/jqSwzNBrEhkZld
+fpLAxScklY2VdjfoMz7gyqZfvhaMTvHCBB2xifbdbNGolXWIRRDANrCKoYHm0jk+c09c+uUnS7X
rZ0ik5yRqvHPE2PLYDVXA+o2BaUuNWi89alsxLVtI1DXORzGM2PSJ2cP0vsIbhPHMxX5eMNemSX8
U6SSRPpwuWWe0bBCepTSousoBWtpW1p2yrlSlkldLrTnLOBJY8kse7E5JFoYSrEeiFySigw4jUUJ
/578WA==
--94eb2c1a1358fcf4ec0547e8bb8c--

