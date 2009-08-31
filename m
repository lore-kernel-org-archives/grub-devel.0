Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiAQD-0003FP-TO
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2009 13:12:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiAQB-0003AF-4I
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:11:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiAQ6-0002xr-71
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:11:58 -0400
Received: from [199.232.76.173] (port=55832 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiAQ6-0002xZ-1s
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:11:54 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:47220)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MiAQ5-0006SU-7H
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:11:53 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id CC7ED4C8147
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 19:11:49 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 7586E4C817E
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 19:11:46 +0200 (CEST)
Message-Id: <6BFA9757-63CF-4290-948D-3B7E2CDBA7DF@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908300521g49834a90j2b28a95ecff1e9c4@mail.gmail.com>
Content-Type: multipart/signed; boundary=Apple-Mail-2-701082965; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Mon, 31 Aug 2009 19:11:46 +0200
References: <d7ead6de0908300521g49834a90j2b28a95ecff1e9c4@mail.gmail.com>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Long environment variables.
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
X-List-Received-Date: Mon, 31 Aug 2009 17:11:59 -0000


--Apple-Mail-2-701082965
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

> Currently we don't have a reliable autodetector to pass hardware info
> to xnu kernel.
> I wanted to let user specify it through environment variables - it
> allows user to e.g. correct wrong entry in dump at boot time. E.g:
> XNU.DeviceProperties.0.path.0=ACPI:167985616:0
> XNU.DeviceProperties.0.path.1=PCI:0:2
> XNU.DeviceProperties.0.property.AAPL01,DataJustify=01000000
> XNU.DeviceProperties.0.property.AAPL01,Pipe=01000000
> ...
> But the problem is that in some dumps I recieved from users one of
> variables is 64K binary.
> As all values in hardware info are binaries they are all hexified.
> So it makes 128K environment variable. One problem is that 'set'
> floods the terminal and another problem is that source <dump> takes
> noticeable time.
> Solutions to consider (ideas collected over freenode):
> 1) make set truncate variables on output unless user passes "set -a"
> or perhaps instead of displaying variable say
> '%s' is %d bytes long.
> unless user specifies 'set -a'
> Additionally make a command loadenvfile for fast loading of  
> environment lists.
> 2) Not use environment variables for this at all. Load binary dumps.
> Eventually have dedicated commands to modify device-properties. This
> perhaps makes faster booting too. (no hexification/dehexification).
> This allows to load dumps from dumping tool without preparsing done by
> userspace tool (not a real issue, dumper is userspace too).
> 3) Use environment variables for only part of device-properties. It's
> both ad-hoc and hard to get right. I would avoid this solution.
> What do you think?

Solution 2, seems to be a good alternative.

Yves
--Apple-Mail-2-701082965
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIGSTCCAwIw
ggJroAMCAQICEAMAOQUZKD6tTRh30DfkC/0wDQYJKoZIhvcNAQEFBQAwYjELMAkGA1UEBhMCWkEx
JTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQ
ZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBMB4XDTA5MDQxNDEzMzA0NloXDTEwMDQxNDEzMzA0
NlowRDEfMB0GA1UEAxMWVGhhd3RlIEZyZWVtYWlsIE1lbWJlcjEhMB8GCSqGSIb3DQEJARYSYmx1
c3NlYXVAemV0YW0ub3JnMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAnHsh2NH/5qb2
4DH07hhK/dO+to+NYeISv+Bv09Jlwk2yVKfBGjBAsk/o0cGteMjrS+8XuxmhRavOkZRq05eg7jIx
j/goVYk77OAVpHwbrvGF50QZdToe7WosgzKmp0Kj1CRsxRETiCr37Z82EaHi7UriR7lh9sAcjdBL
BK/esI84BITMj1X0hwninr5z+aQJhxxK3LNzV5akLMTCHhjm3zbDfy23FdQd38zlZZF7BX8DLjMo
pYQHrMy0dW9jG3wK56+Y1KerpxFKaaF6Vbe7d3qw1T+L6p+MPLkSo+gMpXR9XsVonYLw+ci/Rye+
b48p1/BLd8dPFj8FzfyS9z4KuQIDAQABo1MwUTAPBgNVHQ8BAf8EBQMDB/mAMBEGCWCGSAGG+EIB
AQQEAwIFoDAdBgNVHREEFjAUgRJibHVzc2VhdUB6ZXRhbS5vcmcwDAYDVR0TAQH/BAIwADANBgkq
hkiG9w0BAQUFAAOBgQA0MvI4LNOjcHDzAEPfF/8lnh92rvTwF1kUFrKSVWRaZRNwGoVqnFf8xVZd
FbzslKj2pJnU1jBxHhnz1HxbmRXU0eUloZktCPfcKy+EMnQa5bvMMH3NaKdoAsj6fabJIqRMRs6k
r/4hnYY6V6U6fhjaz8UMueP4Ru/v6zncwMmfpTCCAz8wggKooAMCAQICAQ0wDQYJKoZIhvcNAQEF
BQAwgdExCzAJBgNVBAYTAlpBMRUwEwYDVQQIEwxXZXN0ZXJuIENhcGUxEjAQBgNVBAcTCUNhcGUg
VG93bjEaMBgGA1UEChMRVGhhd3RlIENvbnN1bHRpbmcxKDAmBgNVBAsTH0NlcnRpZmljYXRpb24g
U2VydmljZXMgRGl2aXNpb24xJDAiBgNVBAMTG1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBDQTEr
MCkGCSqGSIb3DQEJARYccGVyc29uYWwtZnJlZW1haWxAdGhhd3RlLmNvbTAeFw0wMzA3MTcwMDAw
MDBaFw0xMzA3MTYyMzU5NTlaMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3Vs
dGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWlu
ZyBDQTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEAxKY8VXNV+065yplaHmjAdQRwnd/p/6Me
7L3N9VvyGna9fww6YfK/Uc4B1OVQCjDXAmNaLIkVcI7dyfArhVqqP3FWy688Cwfn8R+RNiQqE88r
1fOCdz0Dviv+uxg+B79AgAJk16emu59l0cUqVIUPSAR/p7bRPGEEQB5kGXJgt/sCAwEAAaOBlDCB
kTASBgNVHRMBAf8ECDAGAQH/AgEAMEMGA1UdHwQ8MDowOKA2oDSGMmh0dHA6Ly9jcmwudGhhd3Rl
LmNvbS9UaGF3dGVQZXJzb25hbEZyZWVtYWlsQ0EuY3JsMAsGA1UdDwQEAwIBBjApBgNVHREEIjAg
pB4wHDEaMBgGA1UEAxMRUHJpdmF0ZUxhYmVsMi0xMzgwDQYJKoZIhvcNAQEFBQADgYEASIzRUIPq
Cy7MDaNmrGcPf6+svsIXoUOWlJ1/TCG4+DYfqi2fNi/A9BxQIJNwPP2t4WFiw9k6GX6EsZkbAMUa
C4J0niVQlGLH2ydxVyWN3amcOY6MIE9lX5Xa9/eH1sYITq726jTlEBpbNU1341YheILcIRk13iSx
0x1G/11fZU8xggMQMIIDDAIBATB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNz
dWluZyBDQQIQAwA5BRkoPq1NGHfQN+QL/TAJBgUrDgMCGgUAoIIBbzAYBgkqhkiG9w0BCQMxCwYJ
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA4MzExNzExNDZaMCMGCSqGSIb3DQEJBDEWBBQ1
wBR+TyZWFinj4zV1OIS84S5CzTCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAHyi0SNMMsd0AV6G4iU0dpQjaJshd75f8ybEoJiBD
rjmQByGxa2Qmnrw4zqy5eW5u+CF0zcGiMx+5tJ10kqOQtFiaJdCjd87JfRPNBjC9zliAtgSuB2Mv
sc4sBcc2+JVsHOW4K8KKAimLV2Sdn61l0FGH3JZn+ZYRZjpkLGj3SXeMxoxd+lYUmWgWS4diyWVU
MnvxD+yqObS62YFBsDOBdsIfNpd2SwC/JahSWhRItKvMYSzWb2cmKXGo1gRKxXUooG3ERj9YwVS6
V674e1egiFzR4kV+fl+AA0cj2o1o73tvvPgJQxhK1sDCVhziIhUQ7h3HlgrravMWTORxreda/gAA
AAAAAA==

--Apple-Mail-2-701082965--


