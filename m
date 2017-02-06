Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1canUM-0004Ot-54
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 12:54:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51196)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1canUG-0004KR-5a
	for grub-devel@gnu.org; Mon, 06 Feb 2017 12:54:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1canUE-0005at-Tz
	for grub-devel@gnu.org; Mon, 06 Feb 2017 12:54:00 -0500
Received: from mail-yb0-x236.google.com ([2607:f8b0:4002:c09::236]:35750)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jonmccune@google.com>)
	id 1canUE-0005am-Mz
	for grub-devel@gnu.org; Mon, 06 Feb 2017 12:53:58 -0500
Received: by mail-yb0-x236.google.com with SMTP id o65so27737987ybo.2
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 09:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=r55cI3QJ518+PMl2eyxHAO5Nh94YL3W9LxuhTwjckMk=;
	b=UFe/5MDUuN5VwE0L1c4Py22d8JwHO77v52aBgAjLRqpMtKgcIHcgA8BhD8KGHoUAa1
	Zth+Ebm2Av+1CMHhOQrEmpoJCJf382/oe7jJG1LxK1fN1wyQLqUwcWfkoQyhyg0KyZ2A
	UgliEyqgXirAXgTus9Fra57yRCbHBj94SVOjPdEkTV3Hrvtq/9WkTx4KQ08Qp+PY4cGX
	5vDVeVf8qtZgUaeM6eBtaQJ3U89kDSSlVqhxurc+4O8cktC7TfOlEtLgHnS5wWIzetyq
	4th+pvFgYl29UoY8PzSakgNidqxosenxVHvDs6lK46agGZEogFiSoCrkowUbbfDhXqfX
	OJ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=r55cI3QJ518+PMl2eyxHAO5Nh94YL3W9LxuhTwjckMk=;
	b=k8x7TJw6CEV60qXuJ+puiqQq3UBnPRUDGa4ipFrERAbiZW4HCfkaOhL5uTLOmix04b
	SayaiNH5IwRhWjRfOyuH316kgulF1ZBBik4CikIDz+mQUQUQKFNSs9BMzXA4e3gVdnbF
	O8eQqP+YUwi8kV8FGH3KJR54bqedgIH5MIzue+75tfdFNfstDU6CqUIkfowdU0xihX2O
	LEA804qvvGFfT7NqdFeLgpRpslrd8NSwsslLwHiIG6ranV8VAHTk8FvEBhpYahtUjr9C
	eQz7EL7hChKiiFPiQDMHgXV1r+4rvo+xd5zFv/qigQ74KzgcxNicQWNXHHxM0YLIq7fH
	WQYg==
X-Gm-Message-State: AMke39lF9jhspPTQFruA99/GJFE9eBdqpz5S13/IJXgvt7YGLHPohq9WwX4xsUw6EeZV/tZ1cDU6i/F36Rxk+IjQ
X-Received: by 10.37.72.196 with SMTP id v187mr1314474yba.197.1486403637509;
	Mon, 06 Feb 2017 09:53:57 -0800 (PST)
MIME-Version: 1.0
Received: by 10.37.208.70 with HTTP; Mon, 6 Feb 2017 09:53:57 -0800 (PST)
In-Reply-To: <20170206164338.GA4484@srcf.ucam.org>
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
From: Jon McCune <jonmccune@google.com>
Date: Mon, 6 Feb 2017 09:53:57 -0800
Message-ID: <CADtfRCWQiUNaPYRZU2izOvMvfE1DnSBQb6e03XieSeYF-k=JJA@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
	micalg=sha-256; boundary="001a113e4416d37fd30547e05032"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::236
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
X-List-Received-Date: Mon, 06 Feb 2017 17:54:05 -0000

--001a113e4416d37fd30547e05032
Content-Type: multipart/alternative; boundary=001a113e4416cf28150547e05051

--001a113e4416cf28150547e05051
Content-Type: text/plain; charset=UTF-8

Matthew,

On Mon, Feb 6, 2017 at 8:43 AM, Matthew Garrett <mjg59@srcf.ucam.org> wrote:

> On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > See verify.h for the interface. Obviously if you need changes in the API,
> > please say.
>
> I think that's a starting point, but it doesn't seem sufficient for some
> of the cases I care about. For instance, measuring boot state isn't just
> about the files that are read - we also need to measure the commands
> that grub runs


I'm not sure about measuring the commands that GRUB runs. GRUB's config
file is a shell-like language, and measuring that file should give a pretty
good indication of its behavior. In the grey area between "what is code?"
and "what is data?", making the case that grub.cfg is code seems feasible,
which greatly simplifies the work of whatever verifies attestations or
binds/seals data. Although, implementations for these two don't really seem
to be in conflict so maybe GRUB could be configured one way or the other.

(I'm coming at this from the perspective of "gathering golden measurements
by just-run-it-and-see considered harmful".)


> and the command line passed to the kernel, for instance.
>

Agreed.


> Ideally we'd also have more context available in order to make a better
> decision about which PCR to measure something into,


This is definitely interesting. Re: the scenario above, files could get
measured into one place. Commands executed could get measured into another.


> but I can't think of
> a good way to do that simply by hooking open. That also seems to make it
> difficult to implement a handler that should only be verifying some
> objects - for instance, a UEFI secure boot handler only wants to verify
> the kernel (or something that's chainloaded) and ignore everything else.
>
>
Best,
-Jon

--001a113e4416cf28150547e05051
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">Matt=
hew,</div><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote">O=
n Mon, Feb 6, 2017 at 8:43 AM, Matthew Garrett <span dir=3D"ltr">&lt;<a hre=
f=3D"mailto:mjg59@srcf.ucam.org" target=3D"_blank">mjg59@srcf.ucam.org</a>&=
gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D"">On Sun=
, Feb 05, 2017 at 01:28:20PM +0000, Vladimir &#39;phcoder&#39; Serbinenko w=
rote:<br>
&gt; See verify.h for the interface. Obviously if you need changes in the A=
PI,<br>
&gt; please say.<br>
<br>
</span>I think that&#39;s a starting point, but it doesn&#39;t seem suffici=
ent for some<br>
of the cases I care about. For instance, measuring boot state isn&#39;t jus=
t<br>
about the files that are read - we also need to measure the commands<br>
that grub runs</blockquote><div><br></div><div>I&#39;m not sure about measu=
ring the commands that GRUB runs. GRUB&#39;s config file is a shell-like la=
nguage, and measuring that file should give a pretty good indication of its=
 behavior. In the grey area between &quot;what is code?&quot; and &quot;wha=
t is data?&quot;, making the case that grub.cfg is code seems feasible, whi=
ch greatly simplifies the work of whatever verifies attestations or binds/s=
eals data. Although, implementations for these two don&#39;t really seem to=
 be in conflict so maybe GRUB could be configured one way or the other.</di=
v><div><br></div><div>(I&#39;m coming at this from the perspective of &quot=
;gathering golden measurements by just-run-it-and-see considered harmful&qu=
ot;.)</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"> and the command=
 line passed to the kernel, for instance.<br></blockquote><div><br></div><d=
iv>Agreed.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Ideally we&#39;d also have more context available in order to make a better=
<br>
decision about which PCR to measure something into, </blockquote><div><br><=
/div><div>This is definitely interesting. Re: the scenario above, files cou=
ld get measured into one place. Commands executed could get measured into a=
nother.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">but I can&#39;=
t think of<br>
a good way to do that simply by hooking open. That also seems to make it<br=
>
difficult to implement a handler that should only be verifying some<br>
objects - for instance, a UEFI secure boot handler only wants to verify<br>
the kernel (or something that&#39;s chainloaded) and ignore everything else=
.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br></div></div></blockquote><div><=
br></div><div>Best,</div><div>-Jon</div><div><br></div><div>=C2=A0</div></d=
iv></div></div>

--001a113e4416cf28150547e05051--

--001a113e4416d37fd30547e05032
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
RvtLMEBKnbA6jMz0MA0GCWCGSAFlAwQCAQUAoIHUMC8GCSqGSIb3DQEJBDEiBCCyswAVzF2Y5Tdm
irAlsrZCrfPPTxv5+yyuMXXcn8B1oTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3
DQEJBTEPFw0xNzAyMDYxNzUzNTdaMGkGCSqGSIb3DQEJDzFcMFowCwYJYIZIAWUDBAEqMAsGCWCG
SAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEKMAsGCSqGSIb3DQEB
BzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAgjZJNIqJvl3cBv+GEQhtcaU+x4TRTrne
BcizTr6VJVeBeogKR4b7W3B2aI75WeC3jW+/oa4to2D5Kftzsm67ClqkJuIQ6F3qAQfe+PzUAhOg
xvW4jqMfT15IfFq/Bn6iULkuPswq0p39iugehear6b5+MTVJaHpuzZBTDiDlFe1dv51NK7BfpNyz
kuMEVKTq+kIjfIqakg8N6QMYbfWJeVX5ZVI3flNO40UIq1VOR2JIcaMKmx4pi23CqJkXj1BsqJc8
WClTYZyjx9Z3OGmL1UUqtBB8FgwZkchvAiQpL/YNQcnDprsHu9HSfFMhTmVXpcsC3AKJf+L/C1D+
UZ9gbw==
--001a113e4416d37fd30547e05032--

