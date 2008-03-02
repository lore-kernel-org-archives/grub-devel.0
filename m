Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JVkDL-0008VO-62
	for mharc-grub-devel@gnu.org; Sun, 02 Mar 2008 04:10:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JVkDI-0008Sh-W1
	for grub-devel@gnu.org; Sun, 02 Mar 2008 04:10:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JVkDD-0008LQ-Rt
	for grub-devel@gnu.org; Sun, 02 Mar 2008 04:10:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JVkDD-0008L7-K8
	for grub-devel@gnu.org; Sun, 02 Mar 2008 04:10:27 -0500
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1JVkDD-0005ii-43
	for grub-devel@gnu.org; Sun, 02 Mar 2008 04:10:27 -0500
Received: (qmail 8788 invoked from network); 2 Mar 2008 09:43:42 +0100
Received: from m2902p002.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.10.162)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	2 Mar 2008 09:43:42 +0100
Mime-Version: 1.0 (Apple Message framework v753)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <C540120C-6292-40B5-B7EF-D11E7FD37018@it-loops.com>
Content-Type: multipart/signed; micalg=sha1; boundary=Apple-Mail-1-654437335;
	protocol="application/pkcs7-signature"
From: Michael Guntsche <mike@it-loops.com>
Date: Sun, 2 Mar 2008 09:43:40 +0100
X-Mailer: Apple Mail (2.753)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Segfaults and reboots with certain LVM-on-RAID setups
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
X-List-Received-Date: Sun, 02 Mar 2008 09:10:33 -0000


--Apple-Mail-1-654437335
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

Ok, I finally got my hardware and was able to test grub2 on a real  
software RAID.
Apparently I found yet another problem with the lvm code. This yields  
to either complete segfaults with all the grub tools,
or an instant reboot if the lvm module is loaded at boot time.

What is happening exactly.

Setup:

LVM on a RAID-5 software raid with a 1.0 superblock. The 1.0  
superblock is crucial here.

Problem:

The lvm module iterates over every disk. It also checks the raw RAID  
partitions. Now in my case it does find part of the LVM2 header  
(GRUB_LVM_FMTT_MAGIC,...) see disk/lvmc:286. But apparently this is  
only part of the information, the rest is scattered over the other  
RAID disks. So we have the header but the rest of the metadata is  
garbage. The code does not check for this and SEGFAULTS in line 311  
grub_memcpy since p is just FUBAR in this case.

The following patch fixes this for me but as you can see there must  
be a better way to check for this case.


Index: disk/lvm.c
===================================================================
RCS file: /sources/grub/grub2/disk/lvm.c,v
retrieving revision 1.6
diff -u -r1.6 lvm.c
--- disk/lvm.c  9 Feb 2008 10:49:29 -0000 1.6
+++ disk/lvm.c  2 Mar 2008 08:41:01 -0000
@@ -295,6 +295,10 @@
    rlocn = mdah->raw_locns;
    p = q = metadatabuf + grub_le_to_cpu64 (rlocn->offset);

+  /* FIXME find a better way to detect broken LVM metadata */
+  if (!grub_strstr(q, "id = \""))
+    goto fail;
+
    while (*q != ' ')
      q++;


--Apple-Mail-1-654437335
Content-Transfer-Encoding: base64
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Disposition: attachment;
	filename=smime.p7s

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIGIzCCAtww
ggJFoAMCAQICEBd4Zp9b22liUjK/V/e8ZTUwDQYJKoZIhvcNAQEFBQAwYjELMAkGA1UEBhMCWkEx
JTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQ
ZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBMB4XDTA3MTAzMTE2MDMwMVoXDTA4MTAzMDE2MDMw
MVowQzEfMB0GA1UEAxMWVGhhd3RlIEZyZWVtYWlsIE1lbWJlcjEgMB4GCSqGSIb3DQEJARYRbWlr
ZUBpdC1sb29wcy5jb20wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC/D9ePLG2ZNk/Z
NXTRfUq7Rs+3k5M/nqmZ8riQYRnt8sCTj6o/fPS4qjaDf9jRfgbxViROiShFWMoBNJkKg91doJFk
FYdive8ujFfKpPR6FVGu8rN/sHUZM/gowZUcqDyIMAJVr7iiWhQYxP3U4hmprJsmUaGkjBU37Bcw
vJnEZ4gDCgYiZLiHUACDDfsl2xl5r6XvtXV9TsjWA3eQSeju68nQFP0PjFU+UtYfr3z1nFMJpuzE
xStjCEZ+EkYBOHK+RmBaOLEfF2Rq8175oaX5ScotY61s7wjADYesS//bvdcZ11jf/R+UCE90p8iC
Y1TjqqRv+zMc+VpyfG1dt9ELAgMBAAGjLjAsMBwGA1UdEQQVMBOBEW1pa2VAaXQtbG9vcHMuY29t
MAwGA1UdEwEB/wQCMAAwDQYJKoZIhvcNAQEFBQADgYEAgVh3S3v4j1ydxqgc/DWXcO5RRnyfLTjU
bJwYwTdaQVuykeXrT+2ITDIpOpVEqZ7xV/N9aKMM/izyQ8oMvw/J13TUm1N77kNCp5jYy1S+Ntuz
bCdOdFVA5tFVn/nMfmK1Is6NjK+0GmryYPEpn8vaP9ZGy57wCpKZrwmytgm3oPQwggM/MIICqKAD
AgECAgENMA0GCSqGSIb3DQEBBQUAMIHRMQswCQYDVQQGEwJaQTEVMBMGA1UECBMMV2VzdGVybiBD
YXBlMRIwEAYDVQQHEwlDYXBlIFRvd24xGjAYBgNVBAoTEVRoYXd0ZSBDb25zdWx0aW5nMSgwJgYD
VQQLEx9DZXJ0aWZpY2F0aW9uIFNlcnZpY2VzIERpdmlzaW9uMSQwIgYDVQQDExtUaGF3dGUgUGVy
c29uYWwgRnJlZW1haWwgQ0ExKzApBgkqhkiG9w0BCQEWHHBlcnNvbmFsLWZyZWVtYWlsQHRoYXd0
ZS5jb20wHhcNMDMwNzE3MDAwMDAwWhcNMTMwNzE2MjM1OTU5WjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0EwgZ8wDQYJKoZIhvcNAQEBBQADgY0AMIGJAoGBAMSmPFVz
VftOucqZWh5owHUEcJ3f6f+jHuy9zfVb8hp2vX8MOmHyv1HOAdTlUAow1wJjWiyJFXCO3cnwK4Va
qj9xVsuvPAsH5/EfkTYkKhPPK9Xzgnc9A74r/rsYPge/QIACZNenprufZdHFKlSFD0gEf6e20Txh
BEAeZBlyYLf7AgMBAAGjgZQwgZEwEgYDVR0TAQH/BAgwBgEB/wIBADBDBgNVHR8EPDA6MDigNqA0
hjJodHRwOi8vY3JsLnRoYXd0ZS5jb20vVGhhd3RlUGVyc29uYWxGcmVlbWFpbENBLmNybDALBgNV
HQ8EBAMCAQYwKQYDVR0RBCIwIKQeMBwxGjAYBgNVBAMTEVByaXZhdGVMYWJlbDItMTM4MA0GCSqG
SIb3DQEBBQUAA4GBAEiM0VCD6gsuzA2jZqxnD3+vrL7CF6FDlpSdf0whuPg2H6otnzYvwPQcUCCT
cDz9reFhYsPZOhl+hLGZGwDFGguCdJ4lUJRix9sncVcljd2pnDmOjCBPZV+V2vf3h9bGCE6u9uo0
5RAaWzVNd+NWIXiC3CEZNd4ksdMdRv9dX2VPMYIDEDCCAwwCAQEwdjBiMQswCQYDVQQGEwJaQTEl
MCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBl
cnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEBd4Zp9b22liUjK/V/e8ZTUwCQYFKw4DAhoFAKCC
AW8wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMDgwMzAyMDg0MzQw
WjAjBgkqhkiG9w0BCQQxFgQUIzuk4DKM+uQmcsO4c2aBMHiPWlUwgYUGCSsGAQQBgjcQBDF4MHYw
YjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAq
BgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBAhAXeGafW9tpYlIyv1f3
vGU1MIGHBgsqhkiG9w0BCRACCzF4oHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBD
b25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJ
c3N1aW5nIENBAhAXeGafW9tpYlIyv1f3vGU1MA0GCSqGSIb3DQEBAQUABIIBADyDCOS1N9+kbC+r
9UOqhZuCEnRZmweAiizxGaywTxCcz2BtautumD9CZ4IyF2VX+MLaVkEVj1rPHeXEmPgqd5gtdE0S
HjYUAoA9on/CQRirl4w3l4cb3+1bNk/oDtgIIc8H+brXqvVH+FV0n8xfhvPWP46J37DdvTQjU5AM
qIFWJMrSJazBHHLV5l3pyfvM6Bwej02TLk3AKxvlCUfLYCFaqj6whndhVRwWfKJgU2HCWYicR0Ok
82IXeaSb+xQjxJtXBJdrK5M58gtDHOB0BRl9ZHUva+RW6iAj3TdL1sEyYTd+FtZGooTb/Ho0gnDH
Cf1gE3lWacXALfV6yAuYjvIAAAAAAAA=

--Apple-Mail-1-654437335--


